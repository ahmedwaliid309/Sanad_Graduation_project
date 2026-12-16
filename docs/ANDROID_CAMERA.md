# إضافة صلاحية الكاميرا (Android)

في `android/app/src/main/AndroidManifest.xml` ضيف جوه `<manifest>` وفوق `<application>`:

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-feature android:name="android.hardware.camera" android:required="false"/>
```
- السطر الأول لازم، من غيره طلب صلاحية الكاميرا بيتعامل كأنه مرفوض فورًا.
- التاني بيخلي التطبيق يتثبّت على أجهزة من غير كاميرا.

iOS: مفتاح `NSCameraUsageDescription` (موجود في docs/PLATFORM_SETUP.md من الدفعة اللي فاتت).
