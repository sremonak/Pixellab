#!/usr/bin/env python3
"""
Standalone Clean-Room Offline APK Builder for PixelCraft Studio (com.sremonak.pixelcraft)
Note: Primary CI/CD builds run via GitHub Actions (.github/workflows/build-apk.yml) using Gradle 8.9 + AGP 8.5.2.
This script serves as a lightweight offline CLI fallback using aapt2 + javac + dx + apksigner.
"""

import glob
import os
import shutil
import subprocess
import sys
import zipfile

APP_ROOT = os.path.dirname(os.path.abspath(__file__))
JAVA_HOME = os.environ.get("JAVA_HOME", "/usr/local/lib/python3.11/dist-packages/jdk4py/java-runtime")
JAVA_BIN = os.path.join(JAVA_HOME, "bin", "java")
KEYTOOL_BIN = os.path.join(JAVA_HOME, "bin", "keytool")

TOOLCHAIN = os.environ.get("ANDROID_TOOLCHAIN_DIR", "/tmp/android_toolchain")
AAPT2 = os.path.join(TOOLCHAIN, "aapt/package/bin/x64/linux/aapt2")
ANDROID_JAR = os.path.join(TOOLCHAIN, "android-34.jar")
JAVAC_JAR = os.path.join(TOOLCHAIN, "lex.jar")
DX_JAR = os.path.join(TOOLCHAIN, "dx.jar")
APKSIGNER_JAR = os.path.join(TOOLCHAIN, "apksigner.jar")

BUILD_TMP = "/tmp/pixelcraft_build"
OUT_DIR = os.path.join(APP_ROOT, "release")
FINAL_APK = os.path.join(OUT_DIR, "PixelCraft-Studio-v1.0.0.apk")


def run(cmd):
    print(">>", " ".join(cmd))
    res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if res.stdout.strip():
        print(res.stdout.strip())
    if res.returncode != 0:
        print(res.stderr, file=sys.stderr)
        sys.exit(res.returncode)


def prepare_aapt2_manifest(src_manifest, dst_manifest):
    with open(src_manifest, "r", encoding="utf-8") as f:
        xml = f.read()
    if 'package="' not in xml:
        xml = xml.replace(
            '<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
            '<manifest xmlns:android="http://schemas.android.com/apk/res/android"\n'
            '    package="com.sremonak.pixelcraft"\n'
            '    android:versionCode="100"\n'
            '    android:versionName="1.0.0">\n'
            '    <uses-sdk android:minSdkVersion="24" android:targetSdkVersion="34" />',
            1,
        )
    with open(dst_manifest, "w", encoding="utf-8") as f:
        f.write(xml)


def create_4byte_aligned_apk(unsigned_apk, dex_path, aligned_apk):
    entries = []
    store_exts = (".png", ".jpg", ".jpeg", ".webp", ".ogg", ".mp3", ".ttf", ".otf")
    with zipfile.ZipFile(unsigned_apk, "r") as zin:
        for info in zin.infolist():
            data = zin.read(info.filename)
            store = (info.filename == "resources.arsc") or info.filename.lower().endswith(store_exts)
            entries.append((info.filename, data, store))

    with open(dex_path, "rb") as fd:
        entries.append(("classes.dex", fd.read(), False))

    with zipfile.ZipFile(aligned_apk, "w") as zout:
        for fname, data, store in entries:
            zi = zipfile.ZipInfo(fname, (2026, 1, 1, 0, 0, 0))
            zi.create_system = 3
            zi.external_attr = 0o644 << 16
            if store:
                zi.compress_type = zipfile.ZIP_STORED
                cur_offset = zout.fp.tell()
                header_len = 30 + len(fname.encode("utf-8"))
                pad = (4 - ((cur_offset + header_len) % 4)) % 4
                if pad:
                    zi.extra = b"\x00" * pad
            else:
                zi.compress_type = zipfile.ZIP_DEFLATED
            zout.writestr(zi, data)


def main():
    if os.path.exists(BUILD_TMP):
        shutil.rmtree(BUILD_TMP)
    os.makedirs(os.path.join(BUILD_TMP, "gen"), exist_ok=True)
    os.makedirs(os.path.join(BUILD_TMP, "classes"), exist_ok=True)
    os.makedirs(OUT_DIR, exist_ok=True)

    res_dir = os.path.join(APP_ROOT, "app/src/main/res")
    assets_dir = os.path.join(APP_ROOT, "app/src/main/assets")
    src_manifest = os.path.join(APP_ROOT, "app/src/main/AndroidManifest.xml")
    merged_manifest = os.path.join(BUILD_TMP, "AndroidManifest.xml")
    prepare_aapt2_manifest(src_manifest, merged_manifest)
    java_src_dir = os.path.join(APP_ROOT, "app/src/main/java")

    res_zip = os.path.join(BUILD_TMP, "res.zip")
    unsigned_apk = os.path.join(BUILD_TMP, "unsigned.apk")
    dex_file = os.path.join(BUILD_TMP, "classes.dex")
    aligned_apk = os.path.join(BUILD_TMP, "aligned.apk")
    keystore = os.path.join(BUILD_TMP, "pixelcraft.keystore")

    run([AAPT2, "compile", "--dir", res_dir, "-o", res_zip])
    run([
        AAPT2, "link",
        "-I", ANDROID_JAR,
        "--manifest", merged_manifest,
        "-A", assets_dir,
        "--java", os.path.join(BUILD_TMP, "gen"),
        "-o", unsigned_apk,
        res_zip,
    ])

    java_files = sorted(
        glob.glob(os.path.join(java_src_dir, "**/*.java"), recursive=True)
        + glob.glob(os.path.join(BUILD_TMP, "gen/**/*.java"), recursive=True)
    )
    run([
        JAVA_BIN, "-cp", JAVAC_JAR, "com.sun.tools.javac.Main",
        "-bootclasspath", ANDROID_JAR,
        "-source", "1.8", "-target", "1.8",
        "-encoding", "UTF-8",
        "-d", os.path.join(BUILD_TMP, "classes"),
    ] + java_files)

    run([
        JAVA_BIN, "-jar", DX_JAR,
        "--dex", "--min-sdk-version=24",
        f"--output={dex_file}",
        os.path.join(BUILD_TMP, "classes"),
    ])

    create_4byte_aligned_apk(unsigned_apk, dex_file, aligned_apk)

    run([
        KEYTOOL_BIN, "-genkeypair",
        "-keystore", keystore,
        "-storepass", "pixelcraft2026",
        "-keypass", "pixelcraft2026",
        "-alias", "pixelcraft_release",
        "-keyalg", "RSA", "-keysize", "2048", "-validity", "10000",
        "-dname", "CN=PixelCraft Studio, OU=OpenSource, O=Sremonak, L=Dhaka, ST=Dhaka, C=BD",
    ])

    run([
        JAVA_BIN, "-jar", APKSIGNER_JAR, "sign",
        "--ks", keystore,
        "--ks-pass", "pass:pixelcraft2026",
        "--key-pass", "pass:pixelcraft2026",
        "--v1-signing-enabled", "true",
        "--v2-signing-enabled", "true",
        "--v3-signing-enabled", "true",
        "--out", FINAL_APK,
        aligned_apk,
    ])

    run([JAVA_BIN, "-jar", APKSIGNER_JAR, "verify", "--verbose", FINAL_APK])
    shutil.rmtree(BUILD_TMP, ignore_errors=True)
    print(f"\nSUCCESS! Built signed APK: {FINAL_APK} ({os.path.getsize(FINAL_APK):,} bytes)")


if __name__ == "__main__":
    main()
