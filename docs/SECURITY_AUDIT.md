# স্ট্যাটিক সিকিউরিটি ও কোড অডিট রিপোর্ট (Defensive Security Audit)
*(Static Vulnerability & Hardening Analysis of PixelLab v2.2.0)*

ডিকম্পাইল করা সোর্স কোড, `AndroidManifest.xml`, এবং রিসোর্স কনফিগারেশন বিশ্লেষণ করে নিচের সিকিউরিটি ও আর্কিটেকচারাল দুর্বলতাগুলো চিহ্নিত করা হয়েছে। এই রিপোর্টটি শুধুমাত্র ডিফেন্সিভ সিকিউরিটি পর্যালোচনা ও কোড হার্ডেনিংয়ের উদ্দেশ্যে তৈরি।

---

## ১. [High] `.plp` আর্কাইভ এক্সট্রাকশনে Zip Slip পাথ ট্রাভার্সাল (CWE-22)

- **অবস্থান:** `decompiled/src/main/java/com/imaginstudio/imagetools/pixellab/commonFuncs.java` (লাইন `677–704`)
- **কোড বিশ্লেষণ:**
  ```java
  ZipEntry nextEntry = zipInputStream.getNextEntry();
  File file3 = new File(file2, nextEntry.getName());
  ...
  FileOutputStream fileOutputStream = new FileOutputStream(file3);
  ```
- **সমস্যা:** `unzipFile(File file, File file2)` মেথডে `nextEntry.getName()`-এর ভেতরে `../` ট্রাভার্সাল সিকোয়েন্স আছে কি না তা পরীক্ষা করা হয়নি (`file3.getCanonicalPath().startsWith(file2.getCanonicalPath() + File.separator)` চেক অনুপস্থিত)। এছাড়া লুপের ভেতরে `fileOutputStream.close()` এবং শেষে `zipInputStream.close()` কল করা হয়নি (রিসোর্স ও ফাইল ডেসক্রিপ্টর লিক)।
- **প্রভাব:** ইউজার যদি বাইরে থেকে ডাউনলোড করা কোনো ক্ষতিকর `.plp` প্রজেক্ট ফাইল ইমপোর্ট করেন, তবে অ্যাপের নিজস্ব স্যান্ডবক্স ডিরেক্টরির (`/data/data/com.imaginstudio.imagetools.pixellab/`) ফাইল (যেমন `shared_prefs` বা `files`) ওভাররাইট হতে পারে।
- **সমাধান (Remediation):** প্রতিটি `ZipEntry` লেখার আগে ক্যানোনিক্যাল পাথ যাচাই করতে হবে এবং `try-with-resources` ব্যবহার করতে হবে (এই রিপোজিটরির `tools/plp_inspector.py`-এর `safe_extract_plp()` ফাংশনে নিরাপদ ইমপ্লিমেন্টেশন দেওয়া হয়েছে)।

---

## ২. [Medium-High] নেটওয়ার্ক সিকিউরিটি কনফিগে User CA Trust ও Cleartext HTTP সক্রিয় (CWE-295 / CWE-319)

- **অবস্থান:** `decompiled/res/xml/network_security_config.xml`
- **কনফিগারেশন:**
  ```xml
  <network-security-config>
      <base-config cleartextTrafficPermitted="true">
          <trust-anchors>
              <certificates src="system" />
              <certificates src="user" />
          </trust-anchors>
      </base-config>
  </network-security-config>
  ```
- **সমস্যা:** প্রোডাকশন রিলিজ বিল্ডে `<certificates src="user" />` এবং `cleartextTrafficPermitted="true"` গ্লোবাল `<base-config>`-এ চালু রাখা হয়েছে।
- **প্রভাব:** ডিভাইসে ইউজার-ইনস্টলড প্রক্সি সার্টিফিকেট থাকলে অ্যাপের সকল HTTPS ট্রাফিক (অ্যাড SDK ও অ্যানালিটিক্স রিকোয়েস্টসহ) সহজেই Man-in-the-Middle (MitM) ইন্টারসেপ্ট করা সম্ভব এবং এনক্রিপশনবিহীন HTTP সংযোগ অনুমোদিত থাকে।
- **সমাধান:** রিলিজ বিল্ডে `<base-config cleartextTrafficPermitted="false">` ব্যবহার করা এবং `<certificates src="user" />` শুধুমাত্র `<debug-overrides>` ব্লকে সীমাবদ্ধ রাখা।

---

## ৩. [Medium] `FileProvider`-এ অতিরিক্ত প্রশস্ত রুট পাথ এক্সপোজার (CWE-732)

- **অবস্থান:** `decompiled/res/xml/filepaths.xml` এবং `AndroidManifest.xml`
- **কনফিগারেশন:**
  ```xml
  <paths>
      <external-path name="external" path="/" />
      <files-path name="files" path="." />
  </paths>
  ```
- **সমস্যা:** যদিও `FileProvider` নিজে `android:exported="false"`, তবুও `grantUriPermissions="true"` এর সাথে পুরো ইন্টারনাল `files/` ডিরেক্টরি (`path="."`) এবং পুরো এক্সটার্নাল স্টোরেজ রুট (`path="/"`) শেয়ারযোগ্য পাথ হিসেবে ঘোষণা করা হয়েছে। ইমপ্লিসিট ইন্টেন্ট হ্যান্ডলিংয়ে অসাবধানতাবশত URI ফ্ল্যাগ লিক হলে অ্যাপের প্রাইভেট প্রজেক্ট বা অটো-সেভ ফাইল অন্য অ্যাপ পড়তে পারে।
- **সমাধান:** শুধুমাত্র শেয়ার করার নির্দিষ্ট সাবফোল্ডার (যেমন `shared_exports/` বা `shared_plp/`) `filepaths.xml`-এ সীমাবদ্ধ করা।

---

## ৪. [Low-Medium] এক্সপোর্টেড ডায়াগনস্টিক রিসিভার ও ব্যাকআপ ফ্ল্যাগ

1. **`android:allowBackup="true"` (`AndroidManifest.xml`):** ক্লাউড বা ADB ব্যাকআপের মাধ্যমে অ্যাপের `shared_prefs` (যেখানে `USER_PREMIUM` বুলিয়ান ফ্ল্যাগ ক্যাশ থাকে) ও প্রজেক্ট ডাটা এক্সট্রাক্ট/রিস্টোর করা সম্ভব।
2. **ProGuard / R8 অনুপস্থিত:** পুরো রিলিজ APK-তে কোড শ্রিংকিং বা অবফাসকেশন বন্ধ থাকায় অ্যাপের সাইজ বড় হয়েছে (অব্যবহৃত Google/AndroidX ক্লাসসহ ২৫,০০০+ ক্লাস) এবং অভ্যন্তরীণ লজিক ও ডিবাগ লগ ট্যাগ (`Log.d("Test", "mylog ...")`) প্রোডাকশনে রয়ে গেছে।
3. **APK Signature Scheme v3 অনুপস্থিত:** APK-টি `v1` ও `v2` স্কিমে সাইন করা হলেও আধুনিক কী-রোটেশন সাপোর্টযুক্ত `v3` সিগনেচার স্কিম ব্যবহৃত হয়নি।
