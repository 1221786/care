# 🔧 دليل حل المشاكل الشائعة

## 🚨 لو واجهت مشكلة ما، تفقد هنا!

---

## ⚠️ المشكلة #1: خطأ عند تثبيت الحزم

```
❌ الخطأ:
"Package dependencies resolution failed"
```

### ✅ الحل:
```bash
# 1. احذف الملفات المؤقتة
flutter clean

# 2. احذف pubspec.lock
del pubspec.lock

# 3. ثبّت الحزم مرة أخرى
flutter pub get

# 4. إذا لم ينجح:
flutter pub cache repair
```

---

## ⚠️ المشكلة #2: التطبيق لا يبدأ

```
❌ الخطأ:
"Failed to launch app"
```

### ✅ الحل:
```bash
# 1. تأكد من أن المحاكي يعمل
flutter devices

# 2. شغّل المحاكي يدويًا
# من Android Studio أو:
emulator -avd <emulator-name>

# 3. جرّب التشغيل مرة أخرى
flutter run
```

---

## ⚠️ المشكلة #3: اتصال الـ Backend لا يعمل

```
❌ الخطأ:
"Connection refused"
أو
"Failed to connect to localhost"
```

### ✅ الحل:
```bash
# 1. تأكد من تشغيل WAMP Server
# افتح WAMP من تراي الشاشة → لاحظ الرمز أخضر

# 2. تحقق من تشغيل Apache
# في WAMP → Apache → Start/Restart

# 3. تحقق من تشغيل MySQL
# في WAMP → MySQL → Start/Restart

# 4. تحقق من Base URL في services:
# يجب أن يكون: http://localhost/carelink
# وليس: http://127.0.0.1:8000

# 5. جرّب الوصول في المتصفح:
# http://localhost/carelink
# إذا ظهرت صفحة خطأ، فـ Apache لا يعمل
```

---

## ⚠️ المشكلة #4: الفلاتر لا تعمل

```
❌ الخطأ:
"Filters not updating"
أو
"Results always empty"
```

### ✅ الحل:
```dart
// 1. تحقق من أن البيانات تحمّل
// أضف print في _loadProviders():
print('Providers loaded: ${providers.length}');

// 2. تحقق من منطق الفلتر
// في _filterProviders() أضف:
print('Filtered results: ${filteredProviders.length}');

// 3. تأكد من استدعاء setState():
setState(() {});

// 4. تأكد من أن ListViewنتحديث:
// استخدم filteredProviders وليس providers
```

---

## ⚠️ المشكلة #5: تأخير في الفلترة

```
❌ الخطأ:
"Filters are slow"
أو
"App freezes when filtering"
```

### ✅ الحل:
```dart
// 1. استخدم debounce للبحث
// (تأخير 500ms قبل الفلترة)

// 2. تجنب الحسابات الثقيلة في build()
// انقل الفلترة إلى دالة منفصلة

// 3. استخدم const widgets حيث أمكن
const SizedBox(height: 10);

// 4. استخدم ListView.builder بدل ListView
// (يحمّل العناصر عند الحاجة فقط)

ListView.builder(
  itemCount: filteredProviders.length,
  itemBuilder: (context, index) {
    return ProviderCard(filteredProviders[index]);
  },
)
```

---

## ⚠️ المشكلة #6: البيانات فارغة

```
❌ الخطأ:
"No providers found"
أو
"No requests available"
```

### ✅ الحل:
```bash
# 1. تأكد من وجود بيانات في قاعدة البيانات
# من phpMyAdmin:
# http://localhost/phpmyadmin
# تحقق من جداول: careprovider, servicerequest

# 2. تحقق من الـ API في المتصفح:
# http://localhost/carelink/api/providers.php
# يجب أن ترى JSON بالبيانات

# 3. إذا كانت فارغة:
# - أضف بيانات تجريبية
# - تحقق من استعلام SQL في API
# - تأكد من اسم الجدول صحيح
```

---

## ⚠️ المشكلة #7: CORS Error

```
❌ الخطأ:
"CORS policy blocked request"
```

### ✅ الحل:
```php
// في رأس كل ملف PHP، أضف:
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
header('Content-Type: application/json');

// أو إذا كنت على HTTPS:
header('Access-Control-Allow-Origin: https://yourdomain.com');
```

---

## ⚠️ المشكلة #8: JSON Parse Error

```
❌ الخطأ:
"FormatException: Unexpected character..."
```

### ✅ الحل:
```dart
// 1. تحقق من صيغة JSON
// في المتصفح:
// http://localhost/carelink/api/providers.php
// استخدم JSON Viewer لتصحيح الصيغة

// 2. في Dart، تحقق من التحويل:
try {
  final jsonData = jsonDecode(response.body);
  print('JSON valid: $jsonData');
} catch (e) {
  print('JSON Error: $e');
  print('Response: ${response.body}');
}

// 3. تأكد من أن PHP ترجع JSON صحيح:
echo json_encode(['success' => true]);
// وليس:
echo "{'success': true}"; // خطأ
```

---

## ⚠️ المشكلة #9: عدم تذكر بيانات المستخدم

```
❌ الخطأ:
"User logged out after closing app"
```

### ✅ الحل:
```dart
// استخدم shared_preferences للتخزين:

import 'package:shared_preferences/shared_preferences.dart';

// عند الدخول:
SharedPreferences prefs = await SharedPreferences.getInstance();
await prefs.setString('userId', user.id.toString());
await prefs.setString('userEmail', user.email);

// عند الفتح مرة أخرى:
String? userId = prefs.getString('userId');
if (userId != null) {
  // المستخدم موجود، انقله للـ Dashboard
}
```

---

## ⚠️ المشكلة #10: عرض مربع خطأ أحمر

```
❌ الخطأ:
Red Box displayed on screen
```

### ✅ الحل:
```bash
# 1. اقرأ رسالة الخطأ بعناية
# انسخ الخطأ وابحث عنه في Google

# 2. قد يكون السبب:
# - widget غير موجود
# - قيمة null بدون فحص
# - استدعاء دالة غير موجودة

# 3. حل سريع:
# استخدم Try-Catch:
try {
  // الكود الذي يسبب الخطأ
} catch (e) {
  print('Error: $e');
}

# 4. في الواجهة:
Center(
  child: Text('Error: حدث خطأ'),
)
```

---

## ⚠️ المشكلة #11: الفلاتر تختفي

```
❌ الخطأ:
"FilterChips disappeared"
```

### ✅ الحل:
```dart
// تأكد من أن buildscaffold يحتوي على:
SingleChildScrollView(
  child: Column(
    children: [
      // FilterChips
      Row(
        children: [
          FilterChip(...),
        ],
      ),
      // ListView
      ListView(...),
    ],
  ),
)

// أو استخدم CustomScrollView
```

---

## ⚠️ المشكلة #12: الشاشة بيضاء عند الدخول

```
❌ الخطأ:
"White screen after login"
```

### ✅ الحل:
```dart
// في login_screen.dart:
// تأكد من أن Navigator.push يعمل:
if (user != null) {
  Navigator.of(context).pushReplacement(
    MaterialPageRoute(
      builder: (context) => PatientDashboard(user: user),
    ),
  );
}

// تحقق من أن PatientDashboard موجود
// وأنه build() يرجع widget صحيح
```

---

## ⚠️ المشكلة #13: تطبيق يتوقف عند البحث

```
❌ الخطأ:
"App crashes when searching"
```

### ✅ الحل:
```dart
// المشكلة غالباً null pointer

// قبل البحث تحقق:
if (searchQuery.isEmpty) {
  filteredProviders = providers;
} else {
  filteredProviders = providers.where((provider) {
    return provider != null &&  // فحص null
           provider.fullName != null &&
           provider.fullName.toLowerCase()
               .contains(searchQuery.toLowerCase());
  }).toList();
}
setState(() {});
```

---

## ⚠️ المشكلة #14: الألوان لا تظهر

```
❌ الخطأ:
"Colors not showing"
```

### ✅ الحل:
```dart
// في main.dart تحقق من التعريف:
static const Color primaryColor = Color(0xFF667eea);
static const Color secondaryColor = Color(0xFF764ba2);

// استخدم بشكل صحيح:
Container(
  color: CareLink.primaryColor,  // ✓ صحيح
  // وليس:
  color: 0xFF667eea,              // ✗ خطأ
)
```

---

## ⚠️ المشكلة #15: البيانات تحمّل ببطء

```
❌ الخطأ:
"Loading is very slow"
```

### ✅ الحل:
```bash
# 1. تحسين الـ API (PHP side):
# - استخدم indexes في قاعدة البيانات
# - قلل عدد الحقول المرجعة
# - استخدم caching

# 2. تحسين Flutter side:
# - استخدم FutureBuilder مع cache
# - قلل عدد الطلبات
# - استخدم lazy loading

# 3. بشكل عام:
# - استخدم CDN للصور
# - ضغط البيانات
# - استخدم gzip compression
```

---

## 🆘 لو لم تجد الحل

```
1. اقرأ ملفات التوثيق:
   - FLUTTER_APP_GUIDE.md
   - API_INTEGRATION.md
   - FILTERS_GUIDE.md

2. ابحث على Google:
   - انسخ رسالة الخطأ
   - أضف "flutter" أو "dart"

3. تفقد المنتديات:
   - Stack Overflow
   - Flutter Community
   - Reddit r/flutterdev

4. اطلب المساعدة:
   - من فريق التطوير
   - من المجتمع
   - من الدعم التقني
```

---

## 📞 ملخص سريع

| المشكلة | الحل السريع |
|--------|-----------|
| خطأ تثبيت | `flutter clean && flutter pub get` |
| عدم الاتصال | تأكد من WAMP |
| فلاتر بطيئة | استخدم debounce |
| بيانات فارغة | تحقق من DB |
| JSON error | افحص الصيغة |
| الشاشة بيضاء | تحقق من Navigator |
| تطبيق يتوقف | استخدم Try-Catch |
| ألوان غير صحيحة | تحقق من الأكود |

---

## ✅ تم الانتهاء من الحلول

```
اتمنى تكون المشاكل حلّت!
لو في أي مشكلة ثانية، اعود لهنا!
```

---

**© 2026 Care Link - Troubleshooting Guide**

**الحل دائماً موجود! 🚀**
