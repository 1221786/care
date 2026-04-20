# 🔌 دليل الاتصال بـ PHP Backend

## كيف يتصل التطبيق بـ PHP؟

---

## 1️⃣ الإعدادات الأساسية

### Base URL:
```dart
// في جميع الخدمات
static const String baseUrl = 'http://localhost/carelink';
```

### تثبيت مكتبة http:
```yaml
# في pubspec.yaml
dependencies:
  http: ^1.1.0
```

---

## 2️⃣ خدمات الاتصال (Services)

### أ) AuthService - خدمة المصادقة
```dart
// تسجيل الدخول
User? user = await AuthService.login(
  email: 'user@example.com',
  password: 'password123',
  role: 'patient'
);

// التسجيل
bool success = await AuthService.register(
  email: 'new@example.com',
  password: 'password123',
  fullName: 'Ahmed Ali',
  phone: '0599123456',
  role: 'patient',
);
```

### ب) ProviderService - خدمة الأطباء
```dart
// الحصول على جميع الأطباء
List<Provider> providers = await ProviderService.getProviders();

// فلترة حسب التخصص
List<Provider> cardiologists = await ProviderService.getProviders(
  specialization: 'Cardiology'
);

// البحث
List<Provider> results = await ProviderService.searchProviders('Ahmed');

// طلبات الطبيب
List<dynamic> requests = await ProviderService.getProviderRequests(providerId);
```

### ج) ServiceRequestService - خدمة الطلبات
```dart
// طلبات المريض
List<ServiceRequest> requests = 
  await ServiceRequestService.getPatientRequests(patientId);

// فلترة حسب الحالة
List<ServiceRequest> pending = 
  await ServiceRequestService.getPatientRequests(
    patientId,
    status: 'pending'
  );

// إنشاء طلب جديد
bool created = await ServiceRequestService.createRequest(
  patientId: 1,
  providerId: 2,
  serviceType: 'Consultation',
  location: 'Nablus',
  scheduledDate: DateTime.now(),
);

// تحديث الحالة
bool updated = await ServiceRequestService.updateRequestStatus(
  requestId: 1,
  status: 'completed'
);
```

---

## 3️⃣ API Endpoints المطلوبة

### على جانب PHP يجب إنشاء هذه الملفات:

```
carelink/
├── api/
│   ├── login.php                    POST
│   ├── register.php                 POST
│   ├── providers.php                GET
│   ├── search_providers.php         GET
│   ├── patient/
│   │   ├── requests.php             GET
│   │   └── create_request.php       POST
│   ├── provider/
│   │   └── requests.php             GET
│   └── update_status.php            POST
```

---

## 4️⃣ قالب PHP للـ API

### login.php:
```php
<?php
header('Content-Type: application/json');

// استلام البيانات
$input = json_decode(file_get_contents('php://input'), true);

// التحقق من بيانات المستخدم
// ...

if ($userFound) {
    echo json_encode([
        'success' => true,
        'user' => [
            'id' => $user['id'],
            'email' => $user['email'],
            'fullName' => $user['fullName'],
            'phone' => $user['phone'],
            'role' => $user['role'],
            'createdAt' => $user['createdAt'],
        ]
    ]);
} else {
    echo json_encode(['success' => false]);
}
?>
```

### providers.php:
```php
<?php
header('Content-Type: application/json');

// الحصول على الفلترات
$specialization = $_GET['specialization'] ?? '';
$role = $_GET['role'] ?? '';

// إنشاء الاستعلام
$query = "SELECT * FROM careprovider WHERE 1=1";

if (!empty($specialization)) {
    $query .= " AND specialization = '$specialization'";
}

if (!empty($role)) {
    $query .= " AND role = '$role'";
}

// تنفيذ الاستعلام
$result = $conn->query($query);
$providers = [];

while ($row = $result->fetch_assoc()) {
    $providers[] = $row;
}

echo json_encode([
    'success' => true,
    'providers' => $providers
]);
?>
```

### patient/requests.php:
```php
<?php
header('Content-Type: application/json');

// الحصول على طلبات المريض
$patientId = $_GET['patientId'];
$status = $_GET['status'] ?? '';

$query = "SELECT * FROM servicerequest WHERE patientId = $patientId";

if (!empty($status)) {
    $query .= " AND status = '$status'";
}

$result = $conn->query($query);
$requests = [];

while ($row = $result->fetch_assoc()) {
    $requests[] = $row;
}

echo json_encode([
    'success' => true,
    'requests' => $requests
]);
?>
```

---

## 5️⃣ معالجة الأخطاء

### في التطبيق:
```dart
try {
  final user = await AuthService.login(email, password, role);
  if (user != null) {
    // نجح الدخول
    print('تم تسجيل الدخول بنجاح');
  } else {
    // فشل الدخول
    print('بيانات دخول غير صحيحة');
  }
} catch (e) {
  print('خطأ في الاتصال: $e');
  // عرض رسالة خطأ للمستخدم
}
```

---

## 6️⃣ المشاكل الشائعة والحلول

### المشكلة: Connection refused
```
السبب: PHP Server غير مشغل أو Base URL غير صحيح
الحل: 
1. تأكد من تشغيل WAMP
2. تحقق من URL في AuthService
```

### المشكلة: CORS Error
```
السبب: الملفات PHP لا ترسل رؤوس CORS
الحل: أضف هذا في رأس ملفات PHP
```

```php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
```

### المشكلة: البيانات تعود فارغة
```
السبب: الاستعلام لا يرجع نتائج
الحل:
1. تأكد من وجود البيانات في قاعدة البيانات
2. افحص الاستعلام في PHP
3. استخدم echo في PHP للتحقق
```

---

## 7️⃣ اختبار الاتصال

### 1. استخدم Postman أو Insomnia:
```
POST http://localhost/carelink/api/login.php

Body:
{
  "email": "ahmad.khalil@example.com",
  "password": "password123",
  "role": "patient"
}
```

### 2. استخدم curl في Terminal:
```bash
curl -X POST http://localhost/carelink/api/login.php \
  -H "Content-Type: application/json" \
  -d '{
    "email": "ahmad.khalil@example.com",
    "password": "password123",
    "role": "patient"
  }'
```

### 3. في التطبيق:
```dart
// في main.dart أضف اختبار
void main() {
  // اختبر الاتصال
  testConnection();
  runApp(const CareLink());
}

void testConnection() async {
  final user = await AuthService.login(
    'ahmad.khalil@example.com',
    'password123',
    'patient'
  );
  print('اختبار الاتصال: $user');
}
```

---

## 8️⃣ أفضل الممارسات

### 1. استخدم Future وAsync/Await:
```dart
Future<List<Provider>> getProviders() async {
  try {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      // نجح
    }
  } catch (e) {
    print('Error: $e');
  }
}
```

### 2. تعامل مع الأخطاء:
```dart
if (response.statusCode == 200) {
  // 200 = نجح
} else if (response.statusCode == 400) {
  // 400 = خطأ في الطلب
} else if (response.statusCode == 404) {
  // 404 = الملف غير موجود
} else if (response.statusCode == 500) {
  // 500 = خطأ في الخادم
}
```

### 3. استخدم JSON بشكل صحيح:
```dart
// تحويل من JSON
User.fromJson(jsonDecode(response.body));

// تحويل إلى JSON
jsonEncode(user.toJson())
```

---

## ⚙️ التكوين النهائي

### في Flutter:
```dart
// BaseURL واحد لجميع الخدمات
const String baseUrl = 'http://localhost/carelink';

// أو إذا كان على خادم حقيقي
const String baseUrl = 'https://yourdomain.com/carelink';
```

### في PHP:
```php
// تفعيل الأخطاء
error_reporting(E_ALL);
ini_set('display_errors', 1);

// CORS Headers
header('Access-Control-Allow-Origin: *');
header('Content-Type: application/json');

// الاتصال بقاعدة البيانات
$conn = new mysqli("localhost", "root", "", "carelink");
```

---

## 🎯 الملخص

```
1. التطبيق يرسل HTTP Requests إلى PHP
2. PHP يعالج الطلب ويرجع JSON
3. التطبيق يقرأ JSON ويحدّث الواجهة
4. كل هذا يتم بسرعة وسلاسة!
```

---

**© 2026 Care Link - Flutter API Integration**
