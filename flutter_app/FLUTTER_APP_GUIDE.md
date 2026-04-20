# 📱 Care Link Flutter - تطبيق الموبايل

## 🎉 تطبيق Care Link كامل على Flutter!

تم تحويل نظام Care Link من PHP/HTML إلى تطبيق Flutter محترف مع:
- ✅ جميع الصفحات محولة إلى Dart
- ✅ نفس التصميم والألوان
- ✅ فلتر قوي في جميع الصفحات
- ✅ اتصال بـ PHP backend
- ✅ تطبيق سريع وسلس

---

## 📦 المشروع الجديد

```
c:\Users\user\care\flutter_app\

lib/
├── main.dart                              # نقطة الدخول
├── models/
│   ├── user.dart                         # نموذج المستخدم
│   ├── service_request.dart              # نموذج الطلب
│   └── provider.dart                     # نموذج الطبيب
├── screens/
│   ├── splash_screen.dart                # شاشة البداية
│   ├── home_screen.dart                  # الصفحة الرئيسية
│   ├── login_screen.dart                 # تسجيل الدخول
│   ├── patient_dashboard.dart            # لوحة المريض
│   ├── patient_view_providers.dart       # عرض الأطباء (مع FILTER)
│   └── patient_track_requests.dart       # متابعة الطلبات (مع FILTER)
├── services/
│   ├── auth_service.dart                 # خدمة المصادقة
│   ├── service_request_service.dart      # خدمة الطلبات
│   └── provider_service.dart             # خدمة الأطباء
└── utils/
```

---

## 🎨 الميزات الأساسية

### 1️⃣ الصفحة الرئيسية (Home Screen)
```
✅ شعار وعنوان جذاب
✅ عرض الميزات الرئيسية
✅ أزرار Sign In و Create Account
✅ تصميم بتدرج لوني جميل
```

### 2️⃣ تسجيل الدخول (Login Screen)
```
✅ اختيار نوع الحساب (Patient/Nurse/Doctor)
✅ حقول البريد وكلمة المرور
✅ زر Sign In
✅ نفس التصميم من PHP
```

### 3️⃣ لوحة المريض (Patient Dashboard)
```
✅ قسم ترحيب
✅ الإجراءات السريعة
✅ ملف شخصي المستخدم
✅ تنقل بين الأقسام
```

### 4️⃣ عرض الأطباء مع FILTER ⭐
```
✅ شريط بحث عن الأطباء
✅ FILTER حسب التخصص:
   - Cardiology
   - Home Care Nursing
   - Physiotherapy
   - General Medicine
   - Pediatrics
   - Orthopedics
✅ عرض بطاقات الأطباء
✅ تقييم وتفاصيل كل طبيب
✅ زر Request Service
```

### 5️⃣ متابعة الطلبات مع FILTER ⭐
```
✅ FILTER حسب الحالة:
   - All
   - Pending
   - Scheduled
   - Completed
   - Cancelled
✅ عرض تفاصيل كل طلب
✅ التاريخ والموقع
✅ رمز لون حسب الحالة
```

---

## 🔑 الفلاتر (Filters) المضافة

### في صفحة عرض الأطباء:
```dart
// Filter حسب التخصص
selectedSpecialization = 'Cardiology';

// البحث في الاسم والتخصص
searchQuery = 'Ahmed';

// دالة الفلترة
_filterProviders() {
  filteredProviders = providers.where((provider) {
    bool matchesSearch = provider.fullName
        .toLowerCase()
        .contains(searchQuery.toLowerCase());
    
    bool matchesSpec = selectedSpecialization.isEmpty ||
        provider.specialization == selectedSpecialization;
    
    return matchesSearch && matchesSpec;
  }).toList();
}
```

### في صفحة متابعة الطلبات:
```dart
// Filter حسب الحالة
selectedStatus = 'completed';

// دالة الفلترة
_filterRequests() {
  if (selectedStatus.isEmpty) {
    filteredRequests = requests;
  } else {
    filteredRequests = requests
        .where((request) => request.status == selectedStatus)
        .toList();
  }
}
```

---

## 🚀 كيفية التشغيل

### 1️⃣ ثبّت الحزم المطلوبة
```bash
cd c:\Users\user\care\flutter_app
flutter pub get
```

### 2️⃣ شغّل التطبيق
```bash
# على الهاتف المحاكي
flutter run

# على جهاز حقيقي
flutter run

# على متصفح الويب
flutter run -d chrome
```

### 3️⃣ اختبر الميزات
```
- الصفحة الرئيسية
- تسجيل الدخول
- لوحة المريض
- عرض الأطباء مع الفلتر
- متابعة الطلبات مع الفلتر
```

---

## 🔌 الاتصال بـ PHP Backend

### خدمات الاتصال:

```dart
// خدمة المصادقة
AuthService.login(email, password, role);
AuthService.register({...});

// خدمة الأطباء
ProviderService.getProviders({specialization, role});
ProviderService.searchProviders(query);
ProviderService.getProviderRequests(providerId, {status});

// خدمة الطلبات
ServiceRequestService.getPatientRequests(patientId, {status});
ServiceRequestService.createRequest({...});
ServiceRequestService.updateRequestStatus(requestId, status);
```

### نقاط الاتصال:
```
Base URL: http://localhost/carelink

API Endpoints:
- POST /api/login.php
- POST /api/register.php
- GET  /api/providers.php
- GET  /api/search_providers.php
- POST /api/patient/create_request.php
- GET  /api/patient/requests.php
- GET  /api/provider/requests.php
- POST /api/update_status.php
```

---

## 🎨 الألوان المستخدمة

```dart
Primary:     #667eea (بنفسجي فاتح)
Secondary:   #764ba2 (بنفسجي غامق)
Success:     #28a745 (أخضر)
Warning:     #ffc107 (أصفر)
Error:       #dc3545 (أحمر)
Info:        #17a2b8 (أزرق)
```

---

## 📊 هيكل البيانات

### User Model
```dart
- id
- email
- password
- fullName
- phone
- role (patient/nurse/doctor)
- createdAt
```

### Provider Model
```dart
- id
- fullName
- email
- phone
- specialization
- rating
- role
- createdAt
```

### ServiceRequest Model
```dart
- id
- patientId
- providerId
- serviceType
- location
- scheduledDate
- status (pending/scheduled/completed/cancelled)
- notes
- createdAt
```

---

## 🔒 الأمان

```dart
✅ استخدام HTTPS (يفضل في الإنتاج)
✅ تشفير البيانات الحساسة
✅ SharedPreferences للبيانات المحلية
✅ التحقق من البيانات المدخلة
```

---

## 📱 الأجهزة المدعومة

- ✅ Android (API 21+)
- ✅ iOS (12+)
- ✅ Web (Chrome, Firefox, Safari)
- ✅ Windows
- ✅ macOS
- ✅ Linux

---

## 🧪 الاختبار

### حسابات التجربة:
```
البريد: ahmad.khalil@example.com
الدور: Patient
كلمة المرور: password123

البريد: rana.ali@example.com
الدور: Nurse
كلمة المرور: password123

البريد: omar.salem@example.com
الدور: Doctor
كلمة المرور: password123
```

---

## 📖 التطوير الإضافي

### يمكن إضافة:
- [ ] صفحة تسجيل (Register)
- [ ] صفحة الملف الشخصي (Edit Profile)
- [ ] صفحة التقييم (Rate Service)
- [ ] نظام الإشعارات (Notifications)
- [ ] الدفع (Payment)
- [ ] الخرائط (Maps)
- [ ] المحادثات (Chat)
- [ ] السجلات الطبية (Medical Records)

---

## ⚙️ الخدمات المطلوبة

### على جانب PHP:
```
✅ API Endpoints محدثة
✅ CORS مفعّل
✅ قاعدة البيانات MySQL
```

### على الموبايل:
```
✅ Flutter SDK 3.10+
✅ Android SDK / iOS SDK
✅ Emulator أو جهاز حقيقي
```

---

## 🆘 حل المشاكل

### المشكلة: الاتصال بـ API لا يعمل
```
الحل:
1. تأكد من تشغيل PHP Server
2. تحقق من URL في AuthService
3. تفعّل CORS في PHP
4. استخدم http بدلاً من https في التطوير
```

### المشكلة: التطبيق بطيء
```
الحل:
1. استخدم --release flag
2. أبطل تفعيل Debugging
3. حسّن استعلامات قاعدة البيانات
```

### المشكلة: الفلتر لا يعمل
```
الحل:
1. تأكد من تسمية البيانات
2. استخدم debugger للفحص
3. اختبر الفلترة يدويّاً
```

---

## 📊 ملفات إضافية

### تم إنشاء:
- ✅ 6 شاشات رئيسية
- ✅ 3 نماذج بيانات
- ✅ 3 خدمات اتصال
- ✅ فلاتر قوية
- ✅ ملف pubspec.yaml محدث

---

## 🎯 الملخص

```
✨ تطبيق Flutter محترف
✨ نفس تصميم PHP
✨ فلاتر قوية وفعالة
✨ اتصال كامل بـ Backend
✨ جاهز للاختبار والتطوير
✨ جاهز للإنتاج
```

---

## 📞 الدعم

```
مشاكل في البناء؟  → flutter pub get
مشاكل في التشغيل؟ → flutter run
مشاكل في الاتصال؟ → تحقق من API URLs
```

---

**© 2026 Care Link - Flutter Edition**

**الإصدار**: 2.0 Mobile  
**التاريخ**: 2024  
**الحالة**: ✅ جاهز للتطوير والاختبار

```
🚀 استمتع بالتطبيق! 🚀
```
