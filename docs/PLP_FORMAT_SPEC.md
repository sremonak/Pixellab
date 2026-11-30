# PixelLab `.plp` ও `.plab` ফাইল ফরম্যাট স্পেসিফিকেশন
*(Reverse-Engineered File Format Specification for `.plp` Projects & `data.plab` Bundles)*

PixelLab-এর প্রজেক্ট ফাইল (`.plp`), বিল্ট-ইন প্রিসেট (`assets/presets/*/data.plab`), টেক্সট স্টাইল (`assets/textstyles/*/data.plab`) এবং অটো-সেভ স্ন্যাপশট কীভাবে কাজ করে তা `BundleJSONConverter.java`, `appStateConstants.java`, `commonFuncs.java` এবং `MainActivity.java` থেকে সম্পূর্ণ রিভার্স-ইঞ্জিনিয়ার করা হয়েছে।

---

## ১. কন্টেইনার আর্কিটেকচার: `.plp` বনাম `.plab`

### ১.১ `data.plab` (UTF-8 JSON State File)
- `data.plab` হলো একটি একক **UTF-8 এনকোডেড JSON অবজেক্ট**।
- PixelLab রানটাইমে তার সমস্ত প্রজেক্ট স্টেট `android.os.Bundle`-এ রাখে এবং `BundleJSONConverter.convertToJSON(Bundle)` মেথডের মাধ্যমে সেটিকে JSON-এ রূপান্তর করে `data.plab` নামে সেভ করে।

### ১.২ `.plp` (PixelLab Project Archive)
- `.plp` ফাইল হলো একটি স্ট্যান্ডার্ড **ZIP আর্কাইভ** (`commonFuncs.zipFolder` / `commonFuncs.unzipFile` দ্বারা তৈরি ও এক্সট্রাক্ট করা হয়)।
- একটি `.plp` ZIP ফাইলের ভেতরের স্ট্রাকচার:
  ```text
  my_project.plp (ZIP Archive)
  ├── data.plab          # মূল প্রজেক্ট স্টেট (JSON)
  ├── thumb              # প্রজেক্ট প্রিভিউ ইমেজ (PNG অথবা JPEG, এক্সটেনশনবিহীন)
  └── res/               # (ঐচ্ছিক) ইউজারের ইমপোর্ট করা কাস্টম ছবি, টেক্সচার ও কাস্টম ফন্ট ফাইল
      ├── <random_id>.png
      └── <custom_font>.ttf
  ```
- **রিসোর্স পাথ রিলোকেশন (`MainActivity.doOpOnBundleRes`):**
  - প্রজেক্ট সেভ করার সময় (`ResOp.persist`), এক্সটার্নাল গ্যালারি ইমেজ বা ফন্টগুলো `res/` ফোল্ডারে কপি হয় এবং `data.plab`-এ আপেক্ষিক পাথ বসে।
  - প্রজেক্ট লোড করার সময় (`ResOp.fixAbsolute`), আপেক্ষিক পাথগুলো ডিভাইসের লোকাল প্রজেক্ট ডিরেক্টরির অ্যাবসোলিউট পাথে রূপান্তরিত হয়।

---

## ২. `BundleJSONConverter`-এর ডাটা টাইপ নিয়মাবলি (Crucial Serialization Quirks)

`BundleJSONConverter.java` বিশ্লেষণ করে দুটি অত্যন্ত গুরুত্বপূর্ণ নিয়ম পাওয়া গেছে যা কাস্টম `.plp` জেনারেটর বা পার্সার তৈরির জন্য অপরিহার্য:

1. **`Float` ভেরিয়েবলগুলো `String` হিসেবে সেভ হয়!**
   - `BundleJSONConverter.SETTERS` ম্যাপে শুধুমাত্র `Boolean`, `Integer`, `Long`, `Double`, `String`, `String[]`, এবং `JSONArray` সাপোর্ট আছে—**`Float.class` নেই!** (`Unsupported type: class java.lang.Float` এক্সসেপশন ছোড়ে)।
   - তাই PixelLab সকল `float` প্রপার্টি (যেমন `textTextSize: "181.05"`, `textStrokeWidth: "9.0"`, `textRotation: "0.0"`) আগে `String`-এ রূপান্তর করে `Bundle`-এ রাখে।
2. **রঙের মান (Colors) Signed 32-bit ARGB Integer হিসেবে থাকে:**
   - যেমন সাদা `#FFFFFFFF` সেভ হয় `-1` হিসেবে, কালো `#FF000000` সেভ হয় `-16777216` হিসেবে।
   - রূপান্তর সূত্র: `hex_argb = f"#{signed_int & 0xFFFFFFFF:08X}"`।
3. **তালিকা (`JSONArray`) শুধুমাত্র `String` উপাদান গ্রহণ করে:**
   - `JSONArray` ডিসিরিয়ালাইজার প্রতিটি আইটেম `String` কি না পরীক্ষা করে (`bundle.putStringArrayList`)। এজন্য বাউন্ডিং বক্স (`RectF`) বা পয়েন্ট অ্যারে সবসময় স্ট্রিংয়ের অ্যারে (যেমন `["0.0", "0.0", "100.0", "100.0"]`) হিসেবে সংরক্ষিত হয়।

---

## ৩. টপ-লেভেল `data.plab` স্কিমা

```json
{
  "bgType": 2,
  "bgColor": -1,
  "bgGradientType": 2,
  "bgGradientStart": -4867205,
  "bgGradientEnd": -12950681,
  "bgWidth": 1,
  "bgHeight": 1,
  "bgActualWidth": 1280,
  "bgActualHeight": 1280,
  "bgRotation": 0,
  "effectBrightnessVal": 0,
  "effectContrastVal": 0,
  "effectHueVal": 0,
  "effectSaturationVal": 0,
  "effectVignetteEnabled": true,
  "effectVignetteColor": -16777216,
  "effectVignetteAlpha": 66,
  "effectStripesEnabled": true,
  "effectStripesAlpha": 41,
  "effectStripesVal2": 10,
  "effectNoiseEnabled": false,
  "objectsIds": ["shape0", "text0"],
  "textsSelectedId": 0,
  "shapesSelectedId": -1,
  "objectsBundle": {
    "shape0": { "...": "ShapeComponent state" },
    "text0": { "...": "TextComponent state" }
  }
}
```

- **`bgType`:** `1` = Solid Color, `2` = Gradient, `3` = Built-in Asset Image (`assets/bg/...`), `4` = Transparent Checkered PNG, `5` = Local Gallery/Camera Image।
- **`objectsIds`:** পেছনের লেয়ার থেকে সামনের লেয়ার পর্যন্ত Z-order অনুযায়ী আইডি তালিকা (`text0`, `text1`, `shape0` ইত্যাদি)।

---

## ৪. সংক্ষিপ্ত/অবফাসকেটেড ৫৯টি JSON কী-এর ডিকোডিং টেবিল (Rosetta Stone)

পরবর্তী ভার্সনগুলোতে ডেভেলপার ফাইল সাইজ কমাতে ৫৯টি JSON কী সংক্ষিপ্ত কোড আকারে লিখেছেন। `appStateConstants.java` থেকে প্রাপ্ত সম্পূর্ণ ম্যাপিং নিচে দেওয়া হলো (সম্পূর্ণ ২৯৫টি কী `analysis/plab_schema_keys.json` ফাইলে রয়েছে):

| JSON Key (`data.plab`) | আসল কনস্ট্যান্ট নাম (`appStateConstants.java`) | বিবরণ |
|---|---|---|
| `2Xskb7` | `SHAPE_CREATOR_RECT_RADIUS` | ভেক্টর শেপের কর্নার রেডিয়াস |
| `3EBs` | `TEXT_BEZIER_MASK_DATA` | টেক্সটের বেজিয়ার মাস্ক পাথ ডাটা |
| `3GsP` | `SHAPE_CREATOR_ALPHA` | শেপ ক্রিয়েটর ফিল অপাসিটি |
| `3JaWTe` | `SHAPE_CREATOR_STROKE_ALPHA` | শেপ ক্রিয়েটর স্ট্রোক অপাসিটি |
| `5CVh` | `FILL_INFO_STROKE_GRADIENT` | পাথ স্ট্রোক গ্র্যাডিয়েন্ট কনফিগ |
| `5cAUm` | `SHAPE_TEXTURE_MAINTAIN_ASPECT` | শেপ টেক্সচার অ্যাসপেক্ট রেশিও লক |
| `7fQv5` | `SHAPE_ARROW_POSITIONS` | অ্যারো টুলের কন্ট্রোল পয়েন্ট পজিশন |
| `8PDnq` | `OBJECT_GEOMETRY_ONLY` | শুধুমাত্র জিওমেট্রি আপডেট ফ্ল্যাগ |
| `9vwh` | `FILL_INFO_FILL_COLOR` | বেজিয়ার/ড্রয়িং পাথ ফিল কালার |
| `A67W` | `FILL_INFO_FILL_GRADIENT` | বেজিয়ার/ড্রয়িং পাথ ফিল গ্র্যাডিয়েন্ট |
| `B8aw` | `TEXT_BEZIER_MASK_ENABLED` | টেক্সট বেজিয়ার মাস্ক সক্রিয় কি না |
| `BcR2` | `BEZIER_CURVE_RECT` | বেজিয়ার কার্ভ বাউন্ডিং রেকট্যাঙ্গেল |
| `DL4VOEC` | `SHAPE_EFFECTS_HUE` | শেপ/স্টিকারের Hue মান |
| `DtF6Vu` | `SHAPE_BEZIER_DATA` | বেজিয়ার শেপের মূল পাথ ডাটা |
| `Ea` | `ERASER_MASK_REL_AREA` | ইরেজার মাস্কের রিলেটিভ এরিয়া |
| `Eb` | `ERASER_MASK_BLUR` | ইরেজার ব্রাশের ফেদার/ব্লার রেডিয়াস |
| `Ef` | `ERASER_MASK_FILL` | ইরেজার ক্লোজড লুপ ফিল ফ্ল্যাগ |
| `Erasi` | `SHAPE_EFFECTS_SATURATION` | শেপ/স্টিকারের Saturation মান |
| `Ew` | `ERASER_MASK_WIDTH` | ইরেজার স্ট্রোক প্রস্থ |
| `Hhkf80` | `SHAPE_ARROW_SIZE` | অ্যারো পুরুত্ব/সাইজ |
| `J4lv1` | `SHAPE_TEXTURE_IMAGE_CROP_INFO` | শেপ টেক্সচার ক্রপ মেটাডেটা |
| `JrtC` | `FILL_INFO_STROKE_TYPE` | স্ট্রোক ফিল টাইপ (কালার বনাম গ্র্যাডিয়েন্ট) |
| `KIo9` | `SHAPE_ARROW_END_MUL` | অ্যারোর শেষ প্রান্তের হেড স্কেল |
| `Kzd2` | `FILL_INFO_FILL_ALPHA` | পাথ ফিল আলফা |
| `M3XGT` | `SHAPE_TEXTURE_SCALE` | শেপ টেক্সচার স্কেল ফ্যাক্টর |
| `NyqG` | `FILL_INFO_FILL_TYPE` | পাথ ফিল টাইপ |
| `OgjZ25L5` | `SHAPE_ARROW_START_HEAD` | অ্যারোর শুরুর মাথার স্টাইল আইডি |
| `PtD` | `CUSTOM_PATH_DATA` | সিরিয়ালাইজড কাস্টম ভেক্টর পাথ নোড |
| `Qs16` | `FILL_INFO_STROKE_ALPHA` | পাথ স্ট্রোক আলফা |
| `ShpThObAng` | `SHAPE_THREE_D_OBLIQUE_ANGLE` | শেপের 3D অবলিক এক্সট্রুশন কোণ |
| `UJ3K` | `FILL_INFO_STROKE_COLOR` | পাথ স্ট্রোক কালার |
| `UTRQ` | `SHAPE_CREATOR_STROKE_BLUR` | শেপ স্ট্রোক ব্লার/ফেদার |
| `W1Ma0Tw` | `SHAPE_ARROW_STROKE_ALPHA` | অ্যারো স্ট্রোক আলফা |
| `ZpG28v` | `TEXT_PADDING_LEFT` | টেক্সট বাম প্যাডিং |
| `amVtWE` | `SHAPE_ARROW_STYLE` | অ্যারো ফিল/স্ট্রোক স্টাইল |
| `cowrL` | `SHAPE_ARROW_DATA` | অ্যারো অবজেক্ট নেস্টেড বান্ডেল |
| `deNYb4` | `TEXT_PADDING_RIGHT` | টেক্সট ডান প্যাডিং |
| `eP5VGFx` | `SHAPE_ARROW_START_MUL` | অ্যারোর শুরুর মাথার স্কেল |
| `gnnMUtYI` | `SHAPE_EFFECTS_CONTRAST` | শেপ/স্টিকারের Contrast মান |
| `hXt84b` | `SHAPE_ARROW_ALPHA` | অ্যারো ফিল আলফা |
| `lAc1` | `FILL_INFO_CLOSED_CONTOUR` | বেজিয়ার পাথ বন্ধ (Closed) কি না |
| `mHbGHc` | `CROP_INFO_FLIP_VER` | উল্লম্ব ফ্লিপ (Vertical Flip) ফ্ল্যাগ |
| `mfp2JbFB` | `SHAPE_CREATOR_SHAPE_LABEL` | ভেক্টর শেপের ধরন (rect, circle, star, heart...) |
| `mrdCt2Pon` | `SHAPE_CREATOR_STYLE` | ভেক্টর শেপ স্টাইল বান্ডেল |
| `n7gV4v` | `CROP_INFO_FLIP_HOR` | অনুভূমিক ফ্লিপ (Horizontal Flip) ফ্ল্যাগ |
| `qUDmYrz` | `SHAPE_SHAPE_DATA` | শেপ ক্রিয়েটর মূল বান্ডেল |
| `r3g9` | `TEXT_BEZIER_MASK_IN` | টেক্সট মাস্ক মোড (In বনাম Out) |
| `sBmD21` | `SHAPE_BEZIER_MASK_DATA` | শেপ বেজিয়ার মাস্ক পাথ ডাটা |
| `sBmE43` | `SHAPE_BEZIER_MASK_ENABLED` | শেপ বেজিয়ার মাস্ক সক্রিয় কি না |
| `sBmI9O` | `SHAPE_BEZIER_MASK_IN` | শেপ বেজিয়ার মাস্ক মোড (In বনাম Out) |
| `sCOG` | `SHAPE_COLOR_OVERLAY_GRADIENT` | শেপ কালার ওভারলে গ্র্যাডিয়েন্ট |
| `sCOfT` | `SHAPE_COLOR_OVERLAY_FILL_TYPE` | শেপ কালার ওভারলে টাইপ (`1`=Color, `2`=Gradient) |
| `sDFkd3` | `SHAPE_TEXTURE_IMAGE_SRC` | শেপ টেক্সচার ইমেজ সোর্স |
| `tLSWrds` | `TEXT_LETTER_SPACE_WORDS` | অক্ষরের বদলে শব্দের মাঝে স্পেসিং ফ্ল্যাগ |
| `tZP1b` | `SHAPE_ARROW_END_HEAD` | অ্যারোর শেষ প্রান্তের মাথার স্টাইল আইডি |
| `vCScn1x` | `SHAPE_CREATOR_BOUNDING_BOX` | শেপ ক্রিয়েটর বাউন্ডিং বক্স |
| `vtf8` | `FILL_INFO_STROKE_WIDTH` | পাথ স্ট্রোক প্রস্থ |
| `wYdWdLnz` | `SHAPE_EFFECTS_BRIGHTNESS` | শেপ/স্টিকারের Brightness মান |
| `yMR4` | `FILL_INFO_STROKE_CAP` | স্ট্রোক ক্যাপ স্টাইল (Round/Butt/Square) |

---

## ৫. CLI ইন্সপেক্টর ব্যবহারবিধি (`tools/plp_inspector.py`)

এই রিপোজিটরিতে থাকা `tools/plp_inspector.py` ব্যবহার করে যেকোনো `.plp` বা `data.plab` ফাইল সহজেই ডিকোড ও পরীক্ষা করা যাবে:

```bash
# সকল বিল্ট-ইন প্রিসেট ও টেক্সট স্টাইলের সারাংশ দেখুন
python3 tools/plp_inspector.py presets

# যেকোনো data.plab বা .plp ফাইল ডিকোড করুন (হেক্স কালার ও শর্ট কী অ্যানোটেশনসহ)
python3 tools/plp_inspector.py inspect decompiled/assets/presets/5.threed/data.plab --all-keys

# Zip Slip সুরক্ষা সহ নিরাপদে যেকোনো .plp ফাইল আনজিপ করুন
python3 tools/plp_inspector.py extract my_project.plp -o extracted_project/
```
