# PixelLab v2.2.0 — সম্পূর্ণ রিভার্স ইঞ্জিনিয়ারিং ও আর্কিটেকচার রিপোর্ট
*(Complete Reverse Engineering & Technical Architecture Report)*

---

## ১. অ্যাপ্লিকেশন ও বাইনারি পরিচিতি (Binary & Build Metadata)

| বৈশিষ্ট্য (Property) | মান (Value) |
|---|---|
| **App Name** | PixelLab (`@string/app_name`) |
| **Package / Application ID** | `com.imaginstudio.imagetools.pixellab` |
| **Version Name** | `2.2.0` |
| **Version Code** | `2026102001` |
| **Minimum SDK (`minSdkVersion`)** | API `23` (Android 6.0 Marshmallow) |
| **Target / Compile SDK** | API `36` (Android 16) |
| **Android Gradle Plugin (AGP)** | `8.10.1` (`META-INF/com/android/build/gradle/app-metadata.properties`) |
| **Internal Upstream Git Commit** | `33bfa9eeafde84deaa81d2540e1a8fdf1616fbca` (`META-INF/version-control-info.textproto`) |
| **APK File Size** | `30,475,483` bytes (`29.06 MiB` / `30.48 MB`) |
| **Uncompressed Archive Size** | `50,048,573` bytes (`47.73 MiB`, মোট `2,882`টি ZIP এন্ট্রি) |
| **MD5 Checksum** | `acae65dae040e7129b01b61439fc7f3d` |
| **SHA-1 Checksum** | `ebb4ab710b581735974bb1b39662693a284ddc95` |
| **SHA-256 Checksum** | `219437e01c0f09b79ddef01f3fa3107046c911c09859d9059b3f381debb09ce9` |
| **ProGuard / R8 Obfuscation** | **অনুপস্থিত (Disabled)** — অ্যাপের নিজস্ব সকল ক্লাস, মেথড ও ভেরিয়েবলের আসল নাম ১০০% অক্ষত আছে |
| **Native C/C++ Libraries (`lib/`)** | **নেই (`0` `.so` ফাইল)** — ১০০% Pure Java ও Android 2D Graphics API (`Canvas`, `Camera`, `Matrix`, `Bitmap`) ভিত্তিক |

### ডিজিটাল সাইনিং সার্টিফিকেট (APK Signature Verification)
- **Signature Schemes:** `v1 (JAR Signing): true`, `v2 (APK Signature Scheme v2): true`, `v3/v4: false`
- **Signer Subject DN:** `CN=Amine Moussaoui, OU=Mobile Apps, O=Amine, L=Casablanca, ST=Casablanca, C=ma`
- **Public Key:** `RSA 2048-bit`
- **Certificate SHA-256:** `525e0bf790143429743e243a1564971a42e2a342337640aae0a401ebd439410c`
- **Certificate SHA-1:** `7d5550638e2416ddca782f571845de19f427c34f`
- **Certificate MD5:** `bb337c35f244bd8a025fd2fe9a380804`

---

## ২. DEX স্ট্রাকচার ও কোডবেস বিভাজন (Multi-DEX Breakdown)

APK-এর ভেতরে মোট **৫টি DEX বাইনারি** রয়েছে (সবগুলোই `dex\n035\x00` ফরম্যাটে):

1. **`classes.dex` (`8.16 MB`, `8,237` ক্লাস):** AppLovin MAX SDK (`com.applovin.*`), Google Play Services / Firebase, AndroidX কোর ও UI লাইব্রেরি, Google Play Billing (`com.android.billingclient.*`)।
2. **`classes2.dex` (`3.5 KB`, `23` ক্লাস):** D8 কম্পাইলারের সিন্থেটিক API stub ইন্টারফেস।
3. **`classes3.dex` (`7.96 MB`, `10,785` ক্লাস):** সম্পূর্ণভাবে `com.google.*` (Google Mobile Ads / AdMob, ExoPlayer, GMS ইঞ্জিন)।
4. **`classes4.dex` (`5.14 MB`, `4,363` ক্লাস):**
   - **`com.imaginstudio.imagetools.pixellab.*`** — **PixelLab-এর মূল অ্যাপ্লিকেশন কোডবেস** (`935`টি কম্পাইলড ক্লাস → `183`টি টপ-লেভেল `.java` সোর্স ফাইল, মোট **`46,833` লাইন কোড**, **০টি ডিকম্পাইল এরর!**)।
   - সরাসরি ব্যবহৃত ছোট ওপেন-সোর্স লাইব্রেরি: `com.arasthel.asyncjob` (ব্যাকগ্রাউন্ড থ্রেডিং), `com.gun0912.tedpermission` (রানটাইম পারমিশন), `info.hoang8f.android.segmented` (সেগমেন্টেড রেডিও গ্রুপ)।
   - Kotlin Standard Library ও `kotlinx.coroutines`।
5. **`assets/audience_network.dex` (`3.17 MB`, `2,242` ক্লাস):** ডাইনামিক্যালি লোড হওয়া Meta/Facebook Audience Network SDK (`com.facebook.ads.*`)।

---

## ৩. কোর আর্কিটেকচার ও মডিউল বিশ্লেষণ (Application Architecture)

PixelLab একটি **Single-Activity Monolithic Canvas Editor** আর্কিটেকচারে তৈরি, যেখানে কোনো নেটিভ C++/OpenGL শেডার ছাড়াই সম্পূর্ণ গ্রাফিক্স ইঞ্জিন Java-তে কাস্টম `View` ও অফস্ক্রিন `Bitmap`/`Canvas` পাইপলাইনে তৈরি করা হয়েছে।

### মডিউল ম্যাপ (`decompiled/src/main/java/com/imaginstudio/imagetools/pixellab/`)

| সাব-প্যাকেজ / মডিউল | ফাইল সংখ্যা | লাইন সংখ্যা (LOC) | মূল দায়িত্ব (Core Responsibility) |
|---|---:|---:|---|
| `(root / core)` | ৪০ | ১৫,২০২ | `MainActivity`, ক্যানভাস কন্টেইনার (`textContainer`), প্রজেক্ট/স্টাইল/কোটস ব্রাউজার, কালার ও গ্র্যাডিয়েন্ট মেকার, এক্সপোর্ট ডায়ালগ, ইউটিলিটি (`commonFuncs`) ও স্টেট কনস্ট্যান্ট |
| `ShapeObject/` | ১৫ | ৭,২৯৫ | ভেক্টর শেপ (`ShapesCreator`), বেজিয়ার কার্ভ (`BezierPanel`, `customBezier`), ফ্রিহ্যান্ড ড্রয়িং (`DrawingPanel`), অ্যারো টুল (`ArrowPanel`), ইরেজার মাস্ক (`EraserMask`), পার্সপেক্টিভ ওয়ার্প (`PerspectiveTool`) ও ইমেজ/স্টিকার লেয়ার (`ShapeComponent`) |
| `controls/` ও সাবপ্যাকেজ | ৯৩ | ১৫,৬৮৭ | বটম ট্যাব বার (`ThemesTab`, `TextTab`, `ShapesTab`, `BgTab`, `EffectsTab`), সাইড অপশন প্যানেল (`optionExpand`), কাস্টম উইজেট (`SeekArc`, `BezierTools`, `removeColorTools`, `cropView`) ও ফাইল পিকার |
| `TextObject/` | ৩ | ৩,৫৬৩ | টেক্সট রেন্ডারিং ইঞ্জিন (`TextComponent`, `CustomTextView`) এবং ক্লিপ-বাইপাস ক্যানভাস (`superCanvas`) |
| `Image/` ও `ImageInfo/` | ৯ | ১,৯০৪ | ব্যাকগ্রাউন্ড ইমেজ হোল্ডার (`BackgroundImageHolder`), ক্রপার ডায়ালগ (`ImageCropperDialog`), সোর্স অ্যাবস্ট্রাকশন (`ImageSource`) |
| `font/` | ৭ | ৯১৩ | ১০৩টি বিল্ট-ইন ফন্ট ও ইউজারের কাস্টম `.ttf`/`.otf` ফন্ট লোডার, স্প্যান ইন্টারভাল টাইপফেস (`CustomTypefaceSpan`) ও প্রিভিউ অ্যাডাপ্টার |
| `layers/` | ২ | ৮৯২ | ড্র্যাগ-অ্যান্ড-ড্রপ লেয়ার অর্ডারিং, লক/হাইড/মাল্টি-লেয়ার মার্জ ও গ্রুপ ট্রান্সফরমেশন (`LayersHolder`, `LayerObject`) |
| `undo/` | ৩ | ৩৭৮ | `Bundle` স্ন্যাপশট-ভিত্তিক Undo/Redo হিস্ট্রি স্ট্যাক (`History`, `UndoOperation`, `HistoryType`) |
| `effects/` | ৪ | ৩৩২ | পোস্ট-প্রসেসিং কালার ম্যাট্রিক্স (`ColorFilterGenerator`: Hue, Contrast, Brightness, Saturation), Vignette (`vignette_fg`), Noise (`noise_bg`), Stripes (`stripes_bg`) |
| `GoogleTabStrip/` | ২ | ৩৪৬ | কাস্টমাইজড স্লাইডিং ট্যাব ইন্ডিকেটর (`SlidingTabLayout`, `SlidingTabStrip`) |

---

## ৪. গ্রাফিক্স রেন্ডারিং ইঞ্জিন কীভাবে কাজ করে? (Deep Dive into Rendering Pipeline)

PixelLab-এর সবচেয়ে আকর্ষণীয় দিক হলো এর গ্রাফিক্স ইঞ্জিন, যা কোনো OpenGL ES বা C++ ছাড়াই দ্রুত 3D Text, Emboss, Perspective Warp এবং Bezier Mask রেন্ডার করে:

### ৪.১ ক্লিপিং বাইপাস (`TextObject/superCanvas.java`)
সাধারণ Android `TextView` তার বাউন্ডিং বক্সের বাইরে যাওয়া স্ট্রোক, শ্যাডো বা ইটালিক অংশ কেটে ফেলে (`canvas.clipRect(...)`)। PixelLab `android.graphics.Canvas`-কে ইনহেরিট করে `superCanvas` ক্লাস তৈরি করেছে, যেখানে সকল `clipRect(...)` মেথড ওভাররাইড করে `return false;` দেওয়া হয়েছে—ফলে অফস্ক্রিন বিটম্যাপে টেক্সট রেন্ডার করার সময় কোনো স্ট্রোক বা শ্যাডো কেটে যায় না।

### ৪.২ 3D Text ও 3D Shape এক্সট্রুশন (`TextComponent.onDraw` ও `ShapeComponent.onDraw`)
PixelLab দুটি ভিন্ন গাণিতিক পদ্ধতিতে 3D ডেপথ তৈরি করে:
1. **Perspective 3D (`threeDViewType == 1`):**
   - `android.graphics.Camera` ক্লাসের দুটি ইনস্ট্যান্স নেওয়া হয় (`camera` সামনের ফেসের জন্য $z = 0$, এবং `camera2` পেছনের এক্সট্রুশন স্লাইসের জন্য $z = \text{depth}$)।
   - উভয় ক্যামেরায় `rotateX(textRotationX)` ও `rotateY(textRotationY)` প্রয়োগ করা হয়।
   - এরপর একটি লুপে (`ceil(depth / step)` বার) পেছনের স্লাইস থেকে সামনের দিকে `camera2.translate(0, 0, -step)` করে `camera2.getMatrix(mMatrix)` ক্যানভাসে কনক্যাট (`canvas.concat`) করা হয় এবং `bitmap_3d_cache` আঁকা হয়। `threeDQuality` ভেরিয়েবল স্টেপ সাইজ নিয়ন্ত্রণ করে।
2. **Oblique 3D (`threeDViewType == 3`):**
   - ক্যামেরা প্রজেকশনের বদলে অবলিক কোণ $\theta$ (`threeDObliqueAngle`) থেকে ভেক্টর $(\cos\theta \cdot d, -\sin\theta \cdot d)$ হিসাব করা হয় এবং সমান্তরালভাবে পেছন থেকে সামনে প্রতি স্লাইসে `bitmap_3d_cache` অফসেট করে আঁকা হয়।
3. **3D Depth Darkening ও Simulated Lighting:**
   - `PorterDuffColorFilter(Color.argb(darkenAlpha, 0, 0, 0), PorterDuff.Mode.SRC_ATOP)` এবং `EmbossMaskFilter` ব্যবহার করে 3D ডেপথ ও বেভেলে আলোর প্রতিফলন তৈরি করা হয়।

### ৪.৩ 4-Point Perspective Warp (`ShapeObject/PerspectiveTool.java` ও `Matrix.setPolyToPoly`)
টেক্সট বা ইমেজকে যেকোনো ৪-কোণা পার্সপেক্টিভে বাঁকানোর জন্য:
- ইউজারের ড্র্যাগ করা ৪টি নরমালাইজড পয়েন্ট $(p_1, p_2, p_3, p_4)$ নেওয়া হয়।
- পলিগনটি কনভেক্স কি না তা যাচাই করতে কর্ণদ্বয় $(p_1, p_3)$ ও $(p_2, p_4)$ পরস্পরকে ছেদ করে কি না তা `commonFuncs.intersect(point1, point3, point2, point4)` দিয়ে পরীক্ষা করা হয় (যাতে সেলফ-ইন্টারসেক্টিং ওয়ার্পিং ক্র্যাশ না ঘটায়)।
- এরপর `Matrix.setPolyToPoly(srcRectCorners, 0, dstQuadCorners, 0, 4)` দিয়ে হোমোগ্রাফি ম্যাট্রিক্স তৈরি করে সরাসরি `canvas.concat(matrix)` করা হয়।

### ৪.৪ কার্ভড টেক্সট (`CustomTextView.java`) ও আংশিক স্টাইলিং (`spansIntervals.java`)
- **Curved Text:** বৃত্তাকার/বক্রপথে টেক্সট বসানোর জন্য `Path.addArc(...)` ও `canvas.drawTextOnPath(...)` ব্যবহার করা হয় (বাঁকানোর মাত্রা `-360°` থেকে `+360°`)।
- **Sub-string Styling:** পুরো টেক্সটের বদলে নির্দিষ্ট শব্দের রঙ, ফন্ট বা বোল্ড/ইটালিক পরিবর্তন করতে `controls/functions/spansIntervals.java` ক্যারেক্টার ইনডেক্স রেঞ্জ `[start, end]` ট্র্যাক করে এবং কাস্টম `CustomTypefaceSpan` প্রয়োগ করে।

### ৪.৫ কালার ফিল্টার ও ক্রোমা-কী (`ColorFilterGenerator.java` ও `removeColorTools.java`)
- **Color Adjustments:** `5x4` `android.graphics.ColorMatrix` পোস্ট-কনক্যাট করে Hue (ত্রিকোণমিতিক লুমিন্যান্স-সংরক্ষিত রোটেশন), Contrast (`DELTA_INDEX` লুকআপ টেবিল), Brightness ও Saturation হিসাব করা হয়।
- **Erase Color (Chroma Key):** RGB ইউক্লিডীয় দূরত্ব ও টলারেন্স থ্রেশহোল্ড হিসাব করে নির্দিষ্ট রঙের পিক্সেল স্বচ্ছ করা হয় এবং প্রান্ত মসৃণ করতে ডাইলেশন/ব্লার মাস্ক ব্যবহৃত হয়।

---

## ৫. স্টেট ম্যানেজমেন্ট, Undo/Redo ও অটো-সেভ (`MainActivity`, `History`, `BundleJSONConverter`)

- **সম্পূর্ণ প্রজেক্ট স্টেট `android.os.Bundle`-এ থাকে:** ব্যাকগ্রাউন্ড, গ্লোবাল ইফেক্ট এবং প্রতিটি টেক্সট/শেপ অবজেক্ট (`objectsBundle` ও জেড-অর্ডার তালিকা `objectsIds`) নেস্টেড `Bundle` হিসেবে মেমোরিতে সংরক্ষিত হয়।
- **Undo/Redo (`undo/History.java`):** প্রতিটি অ্যাকশনের আগে সংশ্লিষ্ট কম্পোনেন্টের `saveToBundle()` কল করে হিস্ট্রি স্ট্যাকে রাখা হয়। `clearHistory()`-তে ২০টির বেশি অ্যাকশন জমে থাকলে প্রিসেট বদলানোর সময় ইন্টারস্টিশিয়াল অ্যাড ট্রিগার হয় (`MainActivity.java:2728`)।
- **Auto-Save (`MainActivity.autoSave`):** অ্যাপ চলাকালীন নির্দিষ্ট সময় পরপর অভ্যন্তরীণ স্টোরেজে `/data/data/com.imaginstudio.imagetools.pixellab/files/autosave/<timestamp>/data.plab` ফাইলে স্টেট সংরক্ষণ করা হয়।

---

## ৬. মনিটাইজেশন: ইন-অ্যাপ বিলিং ও বিজ্ঞাপন (Billing & Ad Stack)

1. **Google Play Billing v8.0.0 (`MainActivity.java:655-765`):**
   - ইন-অ্যাপ প্রোডাক্ট আইডি (`@string/purchase_sku`): **`premium`** (`inapp` ওয়ান-টাইম পারচেজ)।
   - কেনা থাকলে `TinyDB` (`SharedPreferences` র‍্যাপার)-এ `USER_PREMIUM = true` সেভ হয় এবং `appDefault.isPremium = true` সেট হয়ে প্রো স্টিকার (`assets/pro_stickers/`, ১০১টি প্যাক) আনলক ও বিজ্ঞাপন বন্ধ হয়।
2. **বিজ্ঞাপন নেটওয়ার্ক (Ad Mediation):**
   - **Google AdMob (`play-services-ads 24.9.0`):**
     - Application ID: `ca-app-pub-4585203665014179~5968603633`
     - Banner (Erase Dialog): `ca-app-pub-4585203665014179/6524932981`
     - Banner (Quotes Activity): `ca-app-pub-4585203665014179/4097102850`
     - Banner (Share/Export): `ca-app-pub-4585203665014179/9889462925`
     - Interstitial (Share/Preset Load): `ca-app-pub-4585203665014179/2400877808`
   - **AppLovin MAX Mediation** ও **Meta Audience Network (`audience_network.dex`)** মিডিয়েশন অ্যাডাপ্টার হিসেবে যুক্ত।
   - GDPR কনসেন্টের জন্য Google `UserMessagingPlatform` (UMP) ব্যবহৃত হয়েছে।

---

## ৭. বিল্ট-ইন অ্যাসেট ইনভেন্টরি (`decompiled/assets/`)

- **`assets/fonts/` (`103` ফাইল):** ৪টি ক্যাটাগরিতে (`Basic`, `Fancy`, `Poster`, `non-Latin` — আরবি/ফার্সি/সিরিলিক ফন্টসহ) ট্রুটাইপ (`.ttf`) ও ওপেনটাইপ (`.otf`) ফন্ট।
- **`assets/presets/` (`15`টি প্রিসেট, `30` ফাইল):** প্রতিটি ফোল্ডারে `data.plab` (JSON স্টেট) এবং `thumb` (JPEG প্রিভিউ)।
- **`assets/textstyles/` (`10`টি স্টাইল, `20` ফাইল):** রেডিমেড 3D/Emboss টেক্সট স্টাইল (`data.plab` + PNG `thumb`)।
- **`assets/bg/` (`32`টি ব্যাকগ্রাউন্ড, `64` ফাইল):** পেপার, বকেহ, কার্বন ফাইবার, মিম, রেইন, ফ্লাওয়ার ইত্যাদি হাই-রেজোলিউশন ব্যাকগ্রাউন্ড ও থাম্বনেইল।
- **`assets/stickers/` (`210` ফাইল) ও `assets/pro_stickers/` (`202` ফাইল):** ফ্রি এবং প্রিমিয়াম স্টিকার প্যাক।
- **`assets/emojis/` (`105` ফাইল):** ইমোজি প্যাক।
- **`assets/quotes/` (`8` ফাইল):** ইংরেজি (`en`) ও ফরাসি (`fr`) ভাষায় ক্যাটাগরিভিত্তিক অনুপ্রেরণা, বন্ধুত্ব, সাফল্য ও ভালোবাসার উক্তির JSON ডাটাবেস (`quotes_browser` অ্যাক্টিভিটির জন্য)।
- **`assets/effects/` (`2` ফাইল):** `noise.png` ও `stripe.png` ওভারলে টেক্সচার।
