# ব্যবহৃত থার্ড-পার্টি SDK ও লাইব্রেরি তালিকা
*(Third-Party SDKs, Libraries & Multi-DEX Inventory)*

APK-এর মোট `25,650`টি DEX ক্লাসের মধ্যে `com.imaginstudio.imagetools.pixellab`-এর নিজস্ব ক্লাস `935`টি (`classes4.dex`)। বাকি ক্লাসগুলো নিচের থার্ড-পার্টি SDK ও লাইব্রেরি থেকে এসেছে। রিপোজিটরিকে পরিচ্ছন্ন এবং গিট-বান্ধব রাখতে স্ট্যান্ডার্ড ক্লোজড/অফিশিয়াল SDK-গুলোর জেনারেটেড কোড ডাম্প করার বদলে এখানে ভার্সনসহ সম্পূর্ণ ইনভেন্টরি নথিভুক্ত করা হয়েছে (এবং অ্যাপের সাথে সরাসরি যুক্ত কাস্টম হেল্পার লাইব্রেরিগুলো `decompiled/src/main/java/`-তে রাখা হয়েছে)।

---

## ১. সরাসরি সোর্স-লেভেলে ব্যবহৃত ওপেন-সোর্স UI ও হেল্পার লাইব্রেরি
*(Included in `decompiled/src/main/java/`)*

| প্যাকেজ | ফাইল সংখ্যা | বিবরণ ও উৎস |
|---|---:|---|
| `com.arasthel.asyncjob` | ৩ | ব্যাকগ্রাউন্ড ইমেজ রেন্ডারিং ও প্রজেক্ট লোডিংয়ের জন্য হালকা অ্যাসিঙ্ক্রোনাস টাস্ক লাইব্রেরি (`AsyncJob`) |
| `com.gun0912.tedpermission` | ১২ | স্টোরেজ রানটাইম পারমিশন ডায়ালগ র‍্যাপার (`TedPermission`) |
| `info.hoang8f.android.segmented` | ৩ | iOS-ধাঁচের সেগমেন্টেড বাটন গ্রুপ (`android-segmented-control`, `assets/misc/credit`-এ উল্লেখিত) |
| `...pixellab.controls.SeekBar` | ১৩ | কাস্টমাইজড `DiscreteSeekBar` (`AnderWeb/discreteSeekBar` ফর্ক, অ্যাপের নিজস্ব প্যাকেজে এমবেডেড) |

---

## ২. Google Play, AdMob ও Firebase SDK (`*.properties` থেকে প্রাপ্ত আসল ভার্সন)

| লাইব্রেরি / মডিউল | ভার্সন | ভূমিকা |
|---|---|---|
| `billing` (`com.android.billingclient`) | `8.0.0` | ইন-অ্যাপ পারচেজ (`premium` SKU ওয়ান-টাইম আনলক) |
| `play-services-ads` / `ads-api` | `24.9.0` | Google AdMob ব্যানার ও ইন্টারস্টিশিয়াল বিজ্ঞাপন |
| `user-messaging-platform` | `3.2.0` | ইউরোপিয়ান/GDPR ইউজার কনসেন্ট ফর্ম |
| `firebase-crashlytics` | `18.2.9` | ক্র্যাশ রিপোর্টিং (লিগ্যাসি Fabric API কী সহ) |
| `firebase-analytics` | `20.1.2` | অ্যাপ অ্যানালিটিক্স ও ইভেন্ট ট্র্যাকিং |
| `firebase-common` | `20.1.0` | Firebase কোর রানটাইম |
| `firebase-installations` | `17.0.1` | ইনস্টলেশন আইডি সার্ভিস |
| `play-services-base` / `basement` | `18.0.1` / `18.8.0` | Google Play Services ভিত্তি |
| `play-services-appset` | `16.0.0` | প্রাইভেসি-বান্ধব অ্যাপ সেট আইডি |
| `transport-runtime` / `cct` | `3.1.2` | ক্র্যাশলিটিক্স ও ইভেন্ট লগ ট্রান্সপোর্ট |

---

## ৩. অ্যাড মিডিয়েশন ও ভিডিও প্লেয়ার SDK

| প্যাকেজ | ক্লাস সংখ্যা | DEX অবস্থান | বিবরণ |
|---|---:|---|---|
| `com.applovin.*` | ২,৩৭৭ | `classes.dex` | AppLovin MAX Ad Mediation SDK ও এমবেডেড ExoPlayer |
| `com.facebook.ads.*` | ২,৪১০ | `classes.dex` (`173`) + `assets/audience_network.dex` (`2,237`) | Meta Audience Network ডাইনামিক অ্যাড SDK |
| `com.google.android.exoplayer2.*` | ৪২৯ | `classes3.dex` | ভিডিও বিজ্ঞাপন রেন্ডারিং প্লেয়ার |
| `com.iab.omid.library.*` | ৮২ | `classes4.dex` | IAB Open Measurement SDK (`res/raw/omsdk_v_1_0.js` সহ) |

---

## ৪. AndroidX ও Kotlin রানটাইম (`META-INF/*.version`)

- **AndroidX Core / UI:** `androidx.core:core` (`1.10.1`), `androidx.appcompat:appcompat` (`1.3.1`), `androidx.fragment:fragment` (`1.3.6`), `androidx.activity:activity` (`1.2.4`), `androidx.recyclerview:recyclerview` (`1.2.1`), `androidx.browser:browser` (`1.8.0`), `androidx.webkit:webkit` (`1.11.0`)।
- **Background & Persistence:** `androidx.work:work-runtime` (`2.7.1`), `androidx.room:room-runtime` (`2.5.0`), `androidx.datastore:datastore` (`1.0.0`)।
- **Privacy Sandbox:** `androidx.privacysandbox.ads:ads-adservices` (`1.1.0-beta11`)।
- **Kotlin Ecosystem:** `kotlin.*` স্ট্যান্ডার্ড লাইব্রেরি ও `kotlinx.coroutines.*` (অ্যাড ও AndroidX লাইব্রেরির ডিপেন্ডেন্সি হিসেবে যুক্ত; PixelLab-এর মূল কোড ১০০% Java-তে লেখা)।

*(সম্পূর্ণ মেশিন-রিডেবল ভার্সন তালিকা `analysis/apk_metadata.json` ফাইলে সংরক্ষিত আছে।)*
