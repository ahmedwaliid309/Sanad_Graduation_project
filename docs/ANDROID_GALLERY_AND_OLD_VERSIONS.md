# صلاحية المعرض + دعم نسخ Android القديمة

## 1) الباكدج الجديد
```bash
flutter pub add device_info_plus
```
(بنستخدمه نعرف نسخة Android: صلاحية الصور مختلفة قبل Android 13 وبعده.)

## 2) AndroidManifest.xml
جوه `<manifest>` وفوق `<application>` (الكاميرا كانت مضافة من قبل):
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-feature android:name="android.hardware.camera" android:required="false"/>

<!-- المعرض: Android 12 وأقدم -->
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" android:maxSdkVersion="32"/>
<!-- المعرض: Android 13 وأحدث -->
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
<!-- Android 14+: لما المستخدم يختار "صور محددة" بس -->
<uses-permission android:name="android.permission.READ_MEDIA_VISUAL_USER_SELECTED"/>
```
`maxSdkVersion="32"` معناها إن صلاحية التخزين القديمة متتطلبش على Android 13+.

## 3) أقل نسخة Android
في `android/app/build.gradle.kts` خلّي:
```kotlin
defaultConfig {
    minSdk = flutter.minSdkVersion   // أقل نسخة بتدعمها نسخة Flutter عندك
    targetSdk = flutter.targetSdkVersion
}
```
ومتحطش رقم أعلى منها بإيدك (زي 29 أو 33)، عشان ده بيستبعد أجهزة من غير لزوم.

## 4) جرّب على كذا نسخة
أنشئ emulators: Android 7 (API 24) و Android 10 (API 29) و Android 12 (API 31) و Android 13 (API 33) و Android 14 (API 34).
لازم المعرض يطلب الصلاحية على كلهم، وفي الأقدم من Android 6 الصلاحيات بتتمنح وقت التثبيت.
