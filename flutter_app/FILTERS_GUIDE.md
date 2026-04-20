# 🔍 شرح الفلاتر في تطبيق Care Link Flutter

## الفلاتر المضافة

تم إضافة فلاتر قوية وسهلة الاستخدام في الصفحات المختلفة!

---

## 1️⃣ فلتر عرض الأطباء (Patient View Providers)

### المكان:
```
screens/patient_view_providers.dart
```

### الفلاتر المتاحة:

#### أ) فلتر البحث
```dart
TextField(
  onChanged: (value) {
    setState(() {
      searchQuery = value;
      _filterProviders();
    });
  },
  decoration: InputDecoration(
    hintText: 'Search providers...',
    prefixIcon: const Icon(Icons.search),
  ),
)
```
**الوظيفة**: البحث عن الأطباء بالاسم أو التخصص

#### ب) فلتر التخصص
```dart
final List<String> specializations = [
  'All',
  'Cardiology',
  'Home Care Nursing',
  'Physiotherapy',
  'General Medicine',
  'Pediatrics',
  'Orthopedics',
];

// عرض كـ FilterChips
FilterChip(
  label: Text(spec),
  selected: isSelected,
  onSelected: (value) {
    setState(() {
      selectedSpecialization = spec == 'All' ? '' : spec;
      _filterProviders();
    });
  },
)
```
**الوظيفة**: فلترة الأطباء حسب التخصص

### دالة الفلترة الرئيسية:
```dart
void _filterProviders() {
  filteredProviders = providers.where((provider) {
    // البحث في الاسم والتخصص
    bool matchesSearch = provider.fullName
        .toLowerCase()
        .contains(searchQuery.toLowerCase()) ||
        provider.specialization
            .toLowerCase()
            .contains(searchQuery.toLowerCase());

    // فلتر التخصص
    bool matchesSpec = selectedSpecialization.isEmpty ||
        provider.specialization == selectedSpecialization;

    // النتيجة النهائية
    return matchesSearch && matchesSpec;
  }).toList();

  setState(() {});
}
```

### مثال عملي:
```
1. المستخدم يفتح صفحة عرض الأطباء
2. يرى جميع الأطباء بشكل افتراضي
3. يمكنه:
   - البحث عن "Ahmed" → يظهر جميع الأطباء يسمى أحمد
   - اختيار "Cardiology" → يظهر فقط أطباء القلب
   - البحث و التخصص معاً → أطباء قلب يسمى أحمد
```

---

## 2️⃣ فلتر متابعة الطلبات (Patient Track Requests)

### المكان:
```
screens/patient_track_requests.dart
```

### الفلاتر المتاحة:

#### فلتر الحالة (Status Filter)
```dart
final List<String> statuses = [
  'All',
  'Pending',
  'Scheduled',
  'Completed',
  'Cancelled',
];

// عرض كـ FilterChips
FilterChip(
  label: Text(status),
  selected: isSelected,
  onSelected: (value) {
    setState(() {
      selectedStatus = status == 'All' ? '' : status.toLowerCase();
      _filterRequests();
    });
  },
  selectedColor: const Color(0xFF667eea),
)
```
**الوظيفة**: فلترة الطلبات حسب حالتها

### دالة الفلترة:
```dart
void _filterRequests() {
  if (selectedStatus.isEmpty) {
    // عرض جميع الطلبات
    filteredRequests = requests;
  } else {
    // فلترة حسب الحالة المختارة
    filteredRequests = requests
        .where((request) => request.status == selectedStatus)
        .toList();
  }

  setState(() {});
}
```

### رموز الألوان للحالات:
```dart
final Map<String, Color> statusColors = {
  'pending': const Color(0xFFffc107),      // أصفر
  'scheduled': const Color(0xFF17a2b8),    // أزرق
  'completed': const Color(0xFF28a745),    // أخضر
  'cancelled': const Color(0xFFdc3545),    // أحمر
};
```

### مثال عملي:
```
1. المستخدم يفتح صفحة متابعة الطلبات
2. يرى جميع الطلبات
3. يمكنه:
   - اختيار "Pending" → يظهر الطلبات المعلقة فقط
   - اختيار "Completed" → يظهر الطلبات المكتملة فقط
   - اختيار "All" → يظهر جميع الطلبات
```

---

## 🎨 تصميم الفلاتر

### FilterChip Widget:
```dart
FilterChip(
  label: Text('Filter Text'),
  selected: isSelected,
  onSelected: (value) {
    // تحديث البيانات
  },
  selectedColor: const Color(0xFF667eea),  // اللون عند الاختيار
  labelStyle: TextStyle(
    color: isSelected ? Colors.white : Colors.grey[700],
  ),
)
```

### الميزات:
- ✅ تصميم حديث وملون
- ✅ رد فعل فوري عند الاختيار
- ✅ تغيير اللون حسب الحالة
- ✅ سهل الاستخدام على الموبايل

---

## 🔄 كيفية إضافة فلاتر جديدة

### الخطوات:

#### 1. إضافة متغير الفلتر:
```dart
String selectedNewFilter = '';
List<String> newFilterOptions = ['Option1', 'Option2', 'Option3'];
```

#### 2. إضافة UI للفلتر:
```dart
FilterChip(
  label: Text(option),
  selected: selectedNewFilter == option,
  onSelected: (value) {
    setState(() {
      selectedNewFilter = option;
      _filterData();  // استدعاء دالة الفلترة
    });
  },
)
```

#### 3. إضافة منطق الفلترة:
```dart
void _filterData() {
  filteredList = originalList
    .where((item) => item.matchesFilter(selectedNewFilter))
    .toList();
  
  setState(() {});
}
```

---

## ⚡ الأداء والتحسين

### نصائح:
- استخدم `where()` للفلترة
- استخدم `setState()` بعد التغيير
- تجنب الفلترة في الحلقات
- استخدم `const` للـ Widgets الثابتة

### الكود المثالي:
```dart
void _filterProviders() {
  // فلترة محلية في الذاكرة
  filteredProviders = providers
    .where((provider) => /* الشروط */)
    .toList();
  
  // تحديث واحد فقط
  setState(() {});
}
```

---

## 🧪 الاختبار

### اختبر الفلاتر:
```
1. اختبر فلتر البحث
   - ابحث عن "Ahmed"
   - ابحث عن "Cardiology"
   
2. اختبر فلتر التخصص
   - اختر "Cardiology"
   - اختر "Home Care Nursing"
   - اختر "All"
   
3. اختبر فلتر الحالة
   - اختر "Pending"
   - اختر "Completed"
   - اختر "Cancelled"
   
4. اختبر الفلاتر معاً
   - ابحث عن "Ahmed" + اختر "Cardiology"
   - تحقق من النتائج
```

---

## 📊 مثال عملي شامل

### الكود الكامل للفلترة:

```dart
class PatientViewProviders extends StatefulWidget {
  @override
  State<PatientViewProviders> createState() => _PatientViewProvidersState();
}

class _PatientViewProvidersState extends State<PatientViewProviders> {
  // البيانات
  List<Provider> providers = [];
  List<Provider> filteredProviders = [];
  
  // متغيرات الفلترة
  String selectedSpecialization = '';
  String searchQuery = '';
  
  // الخيارات المتاحة
  final List<String> specializations = [
    'All', 'Cardiology', 'Home Care Nursing', /* ... */
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // شريط البحث
        TextField(
          onChanged: (value) {
            setState(() {
              searchQuery = value;
              _filterProviders();
            });
          },
        ),
        
        // الفلاتر
        Row(
          children: specializations.map((spec) {
            final isSelected = selectedSpecialization == spec;
            return FilterChip(
              label: Text(spec),
              selected: isSelected,
              onSelected: (value) {
                setState(() {
                  selectedSpecialization = spec == 'All' ? '' : spec;
                  _filterProviders();
                });
              },
            );
          }).toList(),
        ),
        
        // النتائج
        Expanded(
          child: ListView.builder(
            itemCount: filteredProviders.length,
            itemBuilder: (context, index) {
              return ProviderCard(provider: filteredProviders[index]);
            },
          ),
        ),
      ],
    );
  }

  // دالة الفلترة
  void _filterProviders() {
    filteredProviders = providers.where((provider) {
      bool matchesSearch = provider.fullName
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
      
      bool matchesSpec = selectedSpecialization.isEmpty ||
          provider.specialization == selectedSpecialization;
      
      return matchesSearch && matchesSpec;
    }).toList();
  }
}
```

---

## 🎯 الملخص

### ما تم إضافته:
- ✅ فلتر بحث نصي
- ✅ فلتر تخصص
- ✅ فلتر حالة الطلبات
- ✅ تصميم حديث وجميل
- ✅ أداء سريع وسلس
- ✅ سهل الاستخدام

### الميزات:
- 🔍 بحث فوري
- 🎨 تصميم ملون وجذاب
- ⚡ أداء عالي
- 📱 يعمل على جميع الأجهزة
- 🔄 تحديث ديناميكي

---

**© 2026 Care Link - Flutter Filters**
