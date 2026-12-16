# إعدادات المنصات (لازم تتعمل مرة واحدة)

## 0) الباكدجات
```bash
flutter pub add image_picker permission_handler shared_preferences
flutter pub get
```
(الأمر ده بيجيب أحدث نسخ متوافقة مع نسخة Flutter عندك.)

## 1) Android — `android/app/src/main/AndroidManifest.xml`
ضيف السطور دي **فوق** `<application ...>` وجوه `<manifest>`:
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
```
من غيرهم طلب صلاحية الموقع بيرجع "مرفوض" فورًا من غير ما يظهر أي dialog.
اختيار صورة من المعرض أو الكاميرا مش محتاج صلاحيات في الـ Manifest.

لو Gradle اشتكى من `compileSdk` بعد إضافة الباكدجات، ارفعه للنسخة اللي بيطلبها الخطأ.

## 2) iOS — `ios/Runner/Info.plist` (لما تبني على Mac)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>بنستخدم موقعك عشان نوريك أقرب مقدمي الخدمة ليك.</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>محتاجين الوصول للصور عشان تختار صورة حسابك.</string>
<key>NSCameraUsageDescription</key>
<string>محتاجين الكاميرا عشان تصوّر صورة حسابك.</string>
```
وبعدها راجع قسم Setup في صفحة permission_handler على pub.dev (فيه إعداد
خاص بـ Podfile / Swift Package Manager حسب طريقة البناء عندك).

## 3) Web (Chrome)
- اختيار الصورة بيفتح نافذة اختيار ملف (والكاميرا مش بتظهر).
- طلب الإشعارات والموقع بيعتمد على المتصفح، والموقع محتاج `localhost` أو HTTPS.
- لو الخاصية مش مدعومة، التطبيق بيطلع رسالة "مش متاحة على الجهاز ده" بدل ما يقع.
