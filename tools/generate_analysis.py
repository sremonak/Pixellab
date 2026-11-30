#!/usr/bin/env python3
"""
Generate structured reverse-engineering metadata from the downloaded PixelLab APK
and decompiled source tree.

Outputs:
  - analysis/apk_metadata.json
  - analysis/class_inventory.json
  - analysis/plab_schema_keys.json
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import xml.etree.ElementTree as ET
import zipfile
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
APK_PATH = (
    ROOT
    / "google_drive"
    / "com.imaginstudio.imagetools.pixellab_2.2.0-2026102001_minAPI23(nodpi)_apkmirror.com.apk"
)
DECOMPILED_DIR = ROOT / "decompiled"
JAVA_APP_ROOT = (
    DECOMPILED_DIR
    / "src"
    / "main"
    / "java"
    / "com"
    / "imaginstudio"
    / "imagetools"
    / "pixellab"
)
ANALYSIS_DIR = ROOT / "analysis"


def parse_manifest(manifest_path: Path) -> dict:
    android_ns = "{http://schemas.android.com/apk/res/android}"
    tree = ET.parse(manifest_path)
    root = tree.getroot()

    permissions = [
        elem.attrib.get(f"{android_ns}name", "")
        for elem in root.findall("uses-permission")
    ]
    custom_permissions = [
        {
            "name": elem.attrib.get(f"{android_ns}name", ""),
            "protectionLevel": elem.attrib.get(f"{android_ns}protectionLevel", ""),
        }
        for elem in root.findall("permission")
    ]

    app_elem = root.find("application")
    activities, services, receivers, providers, meta_data = [], [], [], [], {}
    if app_elem is not None:
        for act in app_elem.findall("activity"):
            intents = []
            for inf in act.findall("intent-filter"):
                actions = [
                    a.attrib.get(f"{android_ns}name", "") for a in inf.findall("action")
                ]
                categories = [
                    c.attrib.get(f"{android_ns}name", "")
                    for c in inf.findall("category")
                ]
                data_mimes = [
                    d.attrib.get(f"{android_ns}mimeType", "")
                    for d in inf.findall("data")
                    if f"{android_ns}mimeType" in d.attrib
                ]
                intents.append(
                    {
                        "actions": actions,
                        "categories": categories,
                        "mimeTypes": data_mimes,
                    }
                )
            activities.append(
                {
                    "name": act.attrib.get(f"{android_ns}name", ""),
                    "exported": act.attrib.get(f"{android_ns}exported"),
                    "theme": act.attrib.get(f"{android_ns}theme"),
                    "intent_filters": intents,
                }
            )
        for srv in app_elem.findall("service"):
            services.append(
                {
                    "name": srv.attrib.get(f"{android_ns}name", ""),
                    "exported": srv.attrib.get(f"{android_ns}exported"),
                    "permission": srv.attrib.get(f"{android_ns}permission"),
                }
            )
        for rcv in app_elem.findall("receiver"):
            receivers.append(
                {
                    "name": rcv.attrib.get(f"{android_ns}name", ""),
                    "exported": rcv.attrib.get(f"{android_ns}exported"),
                    "permission": rcv.attrib.get(f"{android_ns}permission"),
                }
            )
        for prv in app_elem.findall("provider"):
            providers.append(
                {
                    "name": prv.attrib.get(f"{android_ns}name", ""),
                    "authorities": prv.attrib.get(f"{android_ns}authorities"),
                    "exported": prv.attrib.get(f"{android_ns}exported"),
                    "grantUriPermissions": prv.attrib.get(
                        f"{android_ns}grantUriPermissions"
                    ),
                }
            )
        for md in app_elem.findall("meta-data"):
            k = md.attrib.get(f"{android_ns}name", "")
            v = md.attrib.get(
                f"{android_ns}value", md.attrib.get(f"{android_ns}resource", "")
            )
            meta_data[k] = v

    return {
        "package": root.attrib.get("package"),
        "compileSdkVersion": root.attrib.get(f"{android_ns}compileSdkVersion"),
        "compileSdkVersionCodename": root.attrib.get(
            f"{android_ns}compileSdkVersionCodename"
        ),
        "application_flags": {
            "allowBackup": app_elem.attrib.get(f"{android_ns}allowBackup")
            if app_elem is not None
            else None,
            "largeHeap": app_elem.attrib.get(f"{android_ns}largeHeap")
            if app_elem is not None
            else None,
            "extractNativeLibs": app_elem.attrib.get(f"{android_ns}extractNativeLibs")
            if app_elem is not None
            else None,
            "requestLegacyExternalStorage": app_elem.attrib.get(
                f"{android_ns}requestLegacyExternalStorage"
            )
            if app_elem is not None
            else None,
            "preserveLegacyExternalStorage": app_elem.attrib.get(
                f"{android_ns}preserveLegacyExternalStorage"
            )
            if app_elem is not None
            else None,
            "networkSecurityConfig": app_elem.attrib.get(
                f"{android_ns}networkSecurityConfig"
            )
            if app_elem is not None
            else None,
        },
        "uses_permissions": permissions,
        "custom_permissions": custom_permissions,
        "activities": activities,
        "services": services,
        "receivers": receivers,
        "providers": providers,
        "meta_data": meta_data,
    }


def collect_apk_metadata() -> dict:
    raw = APK_PATH.read_bytes()
    hashes = {
        "md5": hashlib.md5(raw).hexdigest(),
        "sha1": hashlib.sha1(raw).hexdigest(),
        "sha256": hashlib.sha256(raw).hexdigest(),
        "size_bytes": len(raw),
        "size_mb": round(len(raw) / (1024 * 1024), 2),
    }

    sdk_properties = {}
    androidx_versions = {}
    dex_entries = []
    asset_categories = Counter()
    total_zip_entries = 0
    uncompressed_bytes = 0
    agp_info = {}
    vcs_commit = None

    with zipfile.ZipFile(APK_PATH) as zf:
        for info in zf.infolist():
            total_zip_entries += 1
            uncompressed_bytes += info.file_size
            name = info.filename
            if name.endswith(".dex"):
                header = zf.open(name).read(8)
                dex_entries.append(
                    {
                        "name": name,
                        "size_bytes": info.file_size,
                        "dex_magic": header.decode("ascii", errors="replace").strip(
                            "\x00\n"
                        ),
                    }
                )
            elif name.endswith(".properties") and "/" not in name:
                text = zf.read(name).decode("utf-8", errors="ignore")
                kv = {}
                for line in text.splitlines():
                    if "=" in line and not line.startswith("#"):
                        k, v = line.split("=", 1)
                        kv[k.strip()] = v.strip()
                sdk_properties[name[:-11]] = kv.get("version", text.strip())
            elif name.startswith("META-INF/") and name.endswith(".version"):
                lib_name = name[len("META-INF/") : -len(".version")]
                androidx_versions[lib_name] = (
                    zf.read(name).decode("utf-8", errors="ignore").strip()
                )
            elif name == "META-INF/com/android/build/gradle/app-metadata.properties":
                for line in (
                    zf.read(name).decode("utf-8", errors="ignore").splitlines()
                ):
                    if "=" in line:
                        k, v = line.split("=", 1)
                        agp_info[k.strip()] = v.strip()
            elif name == "META-INF/version-control-info.textproto":
                txt = zf.read(name).decode("utf-8", errors="ignore")
                m = re.search(r'revision:\s*"([0-9a-f]+)"', txt)
                if m:
                    vcs_commit = m.group(1)

            if name.startswith("assets/") and not name.endswith("/"):
                parts = name.split("/")
                if len(parts) > 1:
                    asset_categories[parts[1]] += 1

    manifest_info = parse_manifest(DECOMPILED_DIR / "AndroidManifest.xml")

    return {
        "file_name": APK_PATH.name,
        "application_id": "com.imaginstudio.imagetools.pixellab",
        "app_name": "PixelLab",
        "version_name": "2.2.0",
        "version_code": 2026102001,
        "min_sdk": 23,
        "target_sdk": 36,
        "compile_sdk": 36,
        "build_tools": {
            **agp_info,
            "git_commit_revision": vcs_commit,
            "obfuscation": "None (ProGuard/R8 disabled on com.imaginstudio.imagetools.pixellab)",
            "native_libraries": [],
        },
        "signing_certificate": {
            "v1_jar_signed": True,
            "v2_apk_signed": True,
            "v3_apk_signed": False,
            "v4_apk_signed": False,
            "subject_dn": "CN=Amine Moussaoui, OU=Mobile Apps, O=Amine, L=Casablanca, ST=Casablanca, C=ma",
            "key_algorithm": "RSA",
            "key_size_bits": 2048,
            "cert_sha256": "525e0bf790143429743e243a1564971a42e2a342337640aae0a401ebd439410c",
            "cert_sha1": "7d5550638e2416ddca782f571845de19f427c34f",
            "cert_md5": "bb337c35f244bd8a025fd2fe9a380804",
            "public_key_sha256": "841612579b8055aa0552193c2f51736af5b5463c835cf9605a1a61fd45420a14",
        },
        "hashes": hashes,
        "archive_summary": {
            "total_entries": total_zip_entries,
            "uncompressed_bytes": uncompressed_bytes,
            "uncompressed_mb": round(uncompressed_bytes / (1024 * 1024), 2),
            "dex_files": dex_entries,
            "asset_breakdown": dict(sorted(asset_categories.items())),
        },
        "manifest": manifest_info,
        "google_firebase_sdks": dict(sorted(sdk_properties.items())),
        "androidx_libraries": dict(sorted(androidx_versions.items())),
    }


def collect_class_inventory() -> dict:
    modules = defaultdict(list)
    total_lines = 0
    total_bytes = 0
    total_files = 0
    synthetic_files = 0

    for java_file in sorted(JAVA_APP_ROOT.rglob("*.java")):
        rel = java_file.relative_to(JAVA_APP_ROOT)
        module = str(rel.parent) if str(rel.parent) != "." else "core"
        content = java_file.read_text(encoding="utf-8", errors="ignore")
        lines = content.count("\n") + 1
        size = java_file.stat().st_size
        is_synthetic = "$$ExternalSyntheticLambda" in java_file.name

        total_files += 1
        total_lines += lines
        total_bytes += size
        if is_synthetic:
            synthetic_files += 1

        methods = re.findall(
            r"(?:public|protected|private)\s+(?:static\s+)?(?:final\s+)?[\w<>\[\],\.\s]+\s+(\w+)\s*\(",
            content,
        )
        classes = re.findall(
            r"(?:public\s+|private\s+|protected\s+)?(?:static\s+)?(?:final\s+|abstract\s+)?(?:class|interface|enum)\s+(\w+)",
            content,
        )

        modules[module].append(
            {
                "file": str(rel),
                "lines": lines,
                "bytes": size,
                "is_synthetic_lambda": is_synthetic,
                "declared_types": classes,
                "method_count_approx": len(methods),
            }
        )

    module_summary = {
        mod: {
            "file_count": len(items),
            "non_synthetic_files": sum(
                1 for i in items if not i["is_synthetic_lambda"]
            ),
            "total_lines": sum(i["lines"] for i in items),
            "total_bytes": sum(i["bytes"] for i in items),
            "files": items,
        }
        for mod, items in sorted(modules.items())
    }

    return {
        "root_package": "com.imaginstudio.imagetools.pixellab",
        "total_java_files": total_files,
        "non_synthetic_java_files": total_files - synthetic_files,
        "synthetic_lambda_files": synthetic_files,
        "total_lines_of_code": total_lines,
        "total_bytes": total_bytes,
        "modules": module_summary,
    }


def collect_plab_schema() -> dict:
    state_file = JAVA_APP_ROOT / "appStateConstants.java"
    action_file = JAVA_APP_ROOT / "appActionConstants.java"

    state_txt = state_file.read_text(encoding="utf-8")
    action_txt = action_file.read_text(encoding="utf-8")

    state_pairs = re.findall(
        r'public static final String (\w+)\s*=\s*"([^"]+)";', state_txt
    )
    action_pairs = re.findall(
        r"public static final int (\w+)\s*=\s*(-?\d+);", action_txt
    )

    key_to_constant = {}
    constant_to_key = {}
    short_obfuscated_keys = {}

    for const_name, json_key in state_pairs:
        constant_to_key[const_name] = json_key
        key_to_constant[json_key] = const_name
        # Keys that are random/short-encoded strings rather than readable camelCase descriptors
        readable_prefixes = (
            "bg",
            "text",
            "shape",
            "effect",
            "object",
            "cropInfo",
            "cropInf",
            "gradient",
            "history",
            "imgSrc",
            "invalid",
        )
        if not json_key.startswith(readable_prefixes):
            short_obfuscated_keys[json_key] = const_name

    actions = {
        const_name: int(code)
        for const_name, code in sorted(action_pairs, key=lambda x: int(x[1]))
    }

    return {
        "total_state_keys": len(state_pairs),
        "short_encoded_keys_count": len(short_obfuscated_keys),
        "short_encoded_keys_map": dict(sorted(short_obfuscated_keys.items())),
        "json_key_to_constant": dict(sorted(key_to_constant.items())),
        "constant_to_json_key": dict(sorted(constant_to_key.items())),
        "action_codes": actions,
    }


def main() -> None:
    ANALYSIS_DIR.mkdir(parents=True, exist_ok=True)

    apk_meta = collect_apk_metadata()
    (ANALYSIS_DIR / "apk_metadata.json").write_text(
        json.dumps(apk_meta, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    class_inv = collect_class_inventory()
    (ANALYSIS_DIR / "class_inventory.json").write_text(
        json.dumps(class_inv, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    plab_schema = collect_plab_schema()
    (ANALYSIS_DIR / "plab_schema_keys.json").write_text(
        json.dumps(plab_schema, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    print(
        f"Generated analysis JSONs:\n"
        f"  - apk_metadata.json ({apk_meta['archive_summary']['total_entries']} zip entries)\n"
        f"  - class_inventory.json ({class_inv['total_java_files']} Java files, {class_inv['total_lines_of_code']} LOC)\n"
        f"  - plab_schema_keys.json ({plab_schema['total_state_keys']} state keys, {plab_schema['short_encoded_keys_count']} short-encoded keys)"
    )


if __name__ == "__main__":
    main()
