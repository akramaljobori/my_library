# مكتبتي (My Library)

تطبيق Flutter للبحث عن الكتب وحفظها في قائمة قراءة.

## الميزات
- البحث عن الكتب من الإنترنت
- حفظ الكتب محلياً، وتحديدها كمقروءة، وحذفها

## التقنيات
- قاعدة البيانات: SQLite (حزمة sqflite)
- API: Open Library Search، بدون مفتاح: https://openlibrary.org/search.json
- OOP: `Book` صنف أساسي، و`SavedBook` يرثه ويعيد تعريف `subtitle`.
  `BookDatabase` و`BookApi` يفصلان تفاصيل البيانات عن الواجهة.

## التشغيل (Android / iOS فقط)
على Windows: شغّل المحاكي ثم انقر `setup.bat`. أو يدوياً:
1. `flutter create . --platforms=android,ios`
2. احذف `test/widget_test.dart` الذي يتم توليده تلقائياً.
3. أضف داخل وسم `manifest` في `android/app/src/main/AndroidManifest.xml`:
   `<uses-permission android:name="android.permission.INTERNET"/>`
4. `flutter pub get`
5. `flutter run`
