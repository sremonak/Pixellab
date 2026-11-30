# PixelCraft Studio (Standalone Open-Source APK) & Reverse Engineering Workspace

এই রিপোজিটরিতে দুটি সম্পূর্ণ অংশ সুসংগঠিতভাবে যুক্ত করা হয়েছে:
1. **[`android-app/`](android-app/README.md) — PixelCraft Studio (`com.sremonak.pixelcraft` v1.0.0):** সম্পূর্ণ স্ক্র্যাচ থেকে **১০০% মৌলিক ক্লিন-রুম Java কোড (`7,590` LOC)** এবং **SIL Open Font License (OFL) ফন্ট** দিয়ে তৈরি বিজ্ঞাপনমুক্ত স্ট্যান্ডঅ্যালোন অ্যান্ড্রয়েড ৩ডি টেক্সট, পোস্টার ও গ্রাফিক ডিজাইন অ্যাপ + সাইনড ইনস্টলযোগ্য APK ([`android-app/release/PixelCraft-Studio-v1.0.0.apk`](android-app/release/PixelCraft-Studio-v1.0.0.apk))।
2. **`decompiled/`, `docs/`, `analysis/`, `tools/` — Reverse Engineering Reference:** Google Drive থেকে ডাউনলোড করা **PixelLab (`com.imaginstudio.imagetools.pixellab` v2.2.0, build `2026102001`)** APK ফাইলটির সম্পূর্ণ রিভার্স ইঞ্জিনিয়ারিং, আন-অবফাসকেটেড Java সোর্স কোড, Dalvik Smali ডিসঅ্যাসেম্বলি, ডিকোড করা XML রিসোর্স এবং `.plp`/`.plab` ফরম্যাট ইন্সপেক্টর টুল।

---

## এক নজরে মূল তথ্য (Key Highlights)

- **১০০% আন-অবফাসকেটেড সোর্স কোড:** PixelLab APK-তে ProGuard/R8 বন্ধ থাকায় এর নিজস্ব **`183`টি Java সোর্স ফাইল (`46,833` লাইন কোড, `935`টি ক্লাস)** সম্পূর্ণ আসল ক্লাস, মেথড ও ভেরিয়েবল নামসহ **০টি এররে** ডিকম্পাইল হয়েছে।
- **পিওর Java 2D/3D গ্রাফিক্স ইঞ্জিন:** অ্যাপটিতে কোনো নেটিভ `.so` (C/C++) লাইব্রেরি বা OpenGL শেডার নেই; এর 3D Text এক্সট্রুশন (`android.graphics.Camera` স্লাইস প্রজেকশন), 4-Corner Perspective Warp (`Matrix.setPolyToPoly`), Emboss (`EmbossMaskFilter`), এবং ক্লিপিং বাইপাস (`superCanvas`) সম্পূর্ণরূপে কাস্টম Java `Canvas` পাইপলাইনে তৈরি।
- **`.plp` ও `.plab` ফরম্যাট ডিকোডিং:** `appStateConstants.java` থেকে সকল **`295`টি স্টেট কী** (যার মধ্যে `DtF6Vu`, `qUDmYrz`, `wYdWdLnz`-এর মতো **`59`টি সংক্ষিপ্ত/এনকোডেড কী** রয়েছে) সম্পূর্ণ ডিকোড করে একটি কার্যকরী CLI টুল (`tools/plp_inspector.py`) যুক্ত করা হয়েছে।

---

## ফোল্ডার স্ট্রাকচার (Repository Structure)

```text
Pixellab/
├── android-app/                          # ১০০% মৌলিক ক্লিন-রুম Android 3D Text & Graphic Studio প্রজেক্ট
│   ├── README.md                         # PixelCraft Studio ফিচার তালিকা ও বিল্ড গাইড
│   ├── build_apk.py                      # অফলাইন স্ট্যান্ডঅ্যালোন APK কম্পাইলার ও v2/v3 সাইনিং স্ক্রিপ্ট
│   ├── release/
│   │   └── PixelCraft-Studio-v1.0.0.apk  # সরাসরি ফোনে ইনস্টলযোগ্য সাইনড Android APK (v1.0.0)
│   └── app/src/main/                     # ১৯টি Java মডিউল (৭,৫৯০ LOC), ৭টি OFL ফন্ট (বাংলাসহ) ও XML রিসোর্স
├── google_drive/                         # Google Drive থেকে ডাউনলোড করা মূল APK ফাইল (.gitignore দ্বারা গিট থেকে বাদ)
├── decompiled/
│   ├── AndroidManifest.xml               # সম্পূর্ণ ডিকোড করা ম্যানিফেস্ট ফাইল
│   ├── apktool.yml                       # SDK ভার্সন (minSdk 23, targetSdk 36) ও রিসোর্স কনফিগ
│   ├── META-INF/                         # AGP 8.10.1 মেটাডেটা, Git commit hash, সার্টিফিকেট ও লাইব্রেরি ভার্সন
│   ├── src/main/java/                    # সম্পূর্ণ ডিকম্পাইলড Java সোর্স কোড (JADX)
│   │   ├── com/imaginstudio/imagetools/pixellab/   # ১৮৩টি কোর PixelLab সোর্স ফাইল (৪৬,৮৩৩ LOC)
│   │   ├── com/arasthel/asyncjob/                  # ব্যাকগ্রাউন্ড রেন্ডারিং হেল্পার
│   │   ├── com/gun0912/tedpermission/              # রানটাইম পারমিশন হেল্পার
│   │   └── info/hoang8f/android/segmented/         # সেগমেন্টেড কন্ট্রোল UI উইজেট
│   ├── smali/
│   │   └── com/imaginstudio/imagetools/pixellab/   # ৯৩৫টি Dalvik Smali ডিসঅ্যাসেম্বলি ফাইল (Baksmali 3.0.8)
│   ├── res/                              # ২,১৪৬টি ডিকোড করা XML লেআউট, ভ্যালু, মেনু ও ড্রয়েবল রিসোর্স
│   └── assets/                           # ৭৪৬টি অ্যাপ অ্যাসেট (১০৩টি ফন্ট, প্রিসেট, স্টিকার, ব্যাকগ্রাউন্ড, কোটস)
├── docs/
│   ├── REVERSE_ENGINEERING_REPORT.md     # বিস্তারিত আর্কিটেকচার, রেন্ডারিং অ্যালগরিদম ও মনিটাইজেশন রিপোর্ট
│   ├── PLP_FORMAT_SPEC.md                # `.plp` ও `.plab` ফাইল ফরম্যাটের সম্পূর্ণ স্পেসিফিকেশন ও শর্ট-কী টেবিল
│   ├── THIRD_PARTY_SDKS.md               # থার্ড-পার্টি SDK, Multi-DEX ব্রেকডাউন ও লাইব্রেরি ভার্সন তালিকা
│   └── SECURITY_AUDIT.md                 # স্ট্যাটিক সিকিউরিটি বিশ্লেষণ (CWE-22 Zip Slip, Network Config ইত্যাদি)
├── analysis/
│   ├── apk_metadata.json                 # হ্যাশ, সাইনিং সার্টিফিকেট, পারমিশন ও SDK ভার্সনের JSON রিপোর্ট
│   ├── class_inventory.json              # ১৮৩টি Java ফাইলের মডিউলভিত্তিক তালিকা ও লাইন সংখ্যা
│   └── plab_schema_keys.json             # ২৯৫টি `.plab`/`.plp` JSON কী ও অ্যাকশন কোডের সম্পূর্ণ ম্যাপিং
└── tools/
    ├── plp_inspector.py                  # `.plp` / `.plab` ফাইল ডিকোডার ও নিরাপদ এক্সট্রাকশন CLI টুল
    └── generate_analysis.py              # মেটাডেটা ও স্কিমা অটো-জেনারেশন স্ক্রিপ্ট
```

---

## ডকুমেন্টেশন ইনডেক্স (Documentation)

1. **[সম্পূর্ণ আর্কিটেকচার ও রিভার্স ইঞ্জিনিয়ারিং রিপোর্ট (`docs/REVERSE_ENGINEERING_REPORT.md`)](docs/REVERSE_ENGINEERING_REPORT.md)** — বিল্ড মেটাডেটা, সাইনিং সার্টিফিকেট, মডিউল ম্যাপ, 3D/Perspective/Bezier গ্রাফিক্স পাইপলাইন ও ইন-অ্যাপ বিলিং/অ্যাড বিশ্লেষণ।
2. **[`.plp` ও `.plab` ফরম্যাট স্পেসিফিকেশন (`docs/PLP_FORMAT_SPEC.md`)](docs/PLP_FORMAT_SPEC.md)** — প্রজেক্ট ফাইল স্ট্রাকচার, `Float`-to-`String` সিরিয়ালাইজেশন নিয়ম এবং ৫৯টি শর্ট-কী ডিকোডিং টেবিল।
3. **[থার্ড-পার্টি SDK ইনভেন্টরি (`docs/THIRD_PARTY_SDKS.md`)](docs/THIRD_PARTY_SDKS.md)** — ৫টি DEX ফাইলের ক্লাস বিভাজন এবং ব্যবহৃত সকল Google/Firebase/AndroidX/Ad SDK ভার্সন।
4. **[স্ট্যাটিক সিকিউরিটি অডিট (`docs/SECURITY_AUDIT.md`)](docs/SECURITY_AUDIT.md)** — `commonFuncs.unzipFile`-এ Zip Slip (CWE-22), `network_security_config.xml`-এ ইউজার CA ট্রাস্ট ও সমাধান।

---

## টুলস ব্যবহারবিধি (Quick Start Commands)

```bash
# ১. APK-এর সকল বিল্ট-ইন প্রিসেট ও 3D টেক্সট স্টাইল তালিকা দেখুন
python3 tools/plp_inspector.py presets

# ২. যেকোনো প্রিসেট বা প্রজেক্ট ফাইল (data.plab / .plp) হেক্স কালার ও কী-নামসহ ডিকোড করুন
python3 tools/plp_inspector.py inspect decompiled/assets/presets/5.threed/data.plab --all-keys

# ৩. Zip Slip সুরক্ষাসহ যেকোনো .plp প্রজেক্ট ফাইল এক্সট্রাক্ট করুন
python3 tools/plp_inspector.py extract path/to/project.plp -o output_folder/

# ৪. অ্যানালাইসিস JSON ফাইলগুলো পুনরায় জেনারেট করুন
python3 tools/generate_analysis.py
```
