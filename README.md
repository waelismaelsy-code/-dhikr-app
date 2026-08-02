# ذكر (Dhikr) — تطبيق إسلامي شامل

مشروع Flutter/Firebase مبني حسب المواصفات المطلوبة: هوية بصرية زمردي/ذهبي، RTL كامل،
صلاة، استغفار، تسبيح، أذكار، قرآن، تحديات، إحصائيات، إعدادات.

## ✅ ما تم بناؤه في هذا المشروع

- **هيكلية كاملة** لمشروع Flutter منظم (core / models / services / screens / widgets / data)
- **الهوية البصرية**: ثيم فاتح وداكن، ألوان زمردي/ذهبي، خط Tajawal العربي، Material 3
- **شاشة البداية** (Splash) بحركة انتقال ناعمة
- **شاشة تسجيل الدخول**: واجهة Google / Apple / بريد إلكتروني / ضيف (منطق Firebase Auth
  جاهز للربط، معلّم بـ TODO)
- **الشاشة الرئيسية**: ترحيب، التاريخ الهجري والميلادي، الصلاة القادمة مع عدّاد تنازلي حي،
  أزرار وصول سريع، ملخص إحصائيات اليوم
- **شاشة أوقات الصلاة**: حساب فعلي عبر مكتبة `adhan` + الموقع الجغرافي، تبديل تنبيهات لكل
  صلاة، سؤال "هل صليت؟" بعد دخول الوقت
- **الاستغفار**: عداد كبير، اهتزاز خفيف، أهداف (33/100/500/1000/مخصص)، رسالة إنجاز
- **التسبيح**: 6 أذكار جاهزة + إمكانية إضافة ذكر مخصص، عداد لكل نوع
- **الأذكار**: 10 تصنيفات (صباح، مساء، نوم، استيقاظ، مسجد، طعام، سفر، منزل، وضوء، متنوعة)
  مع شاشة تفصيلية لكل ذكر وعدّاد تكرار
- **القرآن**: فهرس سور مع بحث، بطاقة "آخر موضع قراءة" (تصميم جاهز، البيانات الكاملة
  للسور الـ114 والتلاوة الصوتية بحاجة لربط API)
- **الإعدادات**: لغة، وضع داكن، إشعارات، طريقة حساب الصلاة، نسخ احتياطي
- **التخزين المحلي (Hive)**: يجعل الاستغفار والتسبيح والأذكار وحالة الصلاة تعمل بالكامل
  دون إنترنت، مع مفاتيح مصمَّمة لتُزامَن لاحقًا مع Firestore

## ⚠️ ما يحتاج عملًا إضافيًا قبل النشر

هذا مشروع بحجم تطبيق تجاري كامل (صلاة + قرآن + مصادقة + دفع + إشعارات + نظام إنجازات)،
وما سبق هو أساس متين وقابل للتشغيل، لكن يبقى:

1. **ربط Firebase الفعلي**: إنشاء مشروع على [Firebase Console](https://console.firebase.google.com)
   وتشغيل `flutterfire configure` لتوليد `firebase_options.dart` وملفات
   `google-services.json` / `GoogleService-Info.plist`
2. **منطق Firebase Auth الفعلي** في `login_screen.dart` (google_sign_in, sign_in_with_apple،
   تسجيل بالبريد وكلمة المرور مع تحقق)
3. **مزامنة Firestore**: رفع/تنزيل بيانات `LocalStorageService` من/إلى `users/{uid}`
4. **بيانات القرآن الكاملة**: نص السور الـ114 (استخدام حزمة بيانات محلية أو API مثل
   alquran.cloud) + تشغيل التلاوة الصوتية عبر `just_audio` + تنزيل للاستماع دون اتصال
5. **الإشعارات**: جدولة تنبيهات الصلاة الفعلية عبر `flutter_local_notifications` بناءً
   على الأوقات المحسوبة، ودمج `firebase_messaging` للإشعارات السحابية (تذكير أذكار،
   تحديات، إلخ)
6. **نظام التحديات والإنجازات**: شاشات UI وربطها بالإحصائيات الفعلية (الهيكل في
   `models/app_models.dart` جاهز: `Challenge` و`Achievement`)
7. **الرسوم البيانية**: شاشة إحصائيات كاملة باستخدام `fl_chart` (يومي/أسبوعي/شهري)
8. **الاشتراك المدفوع (Premium)**: ربط `in_app_purchase` أو RevenueCat
9. **إدارة الحالة**: تم تجهيز `flutter_riverpod` في pubspec، ويُنصح بنقل منطق كل شاشة
   إلى Providers بدل `setState` عند التوسع
10. **الأيقونات وشعار التطبيق** وصور splash فعلية (حاليًا Icon بسيط كبديل مؤقت)
11. **دعم iOS الكامل**: أذونات Info.plist (الموقع، الإشعارات)، وربط Apple Sign-In من
    Apple Developer Console

## 🚀 التشغيل محليًا

```bash
flutter pub get
flutterfire configure   # بعد إنشاء مشروع Firebase
flutter run
```

## 🗂️ هيكلية المجلدات

```
lib/
  core/
    constants/app_colors.dart   # هوية الألوان
    theme/app_theme.dart        # الثيم الفاتح والداكن
  models/app_models.dart        # نماذج البيانات (صلاة، ذكر، تحدي، إنجاز، إحصائية)
  services/
    local_storage_service.dart  # Hive - يعمل دون إنترنت
    prayer_times_service.dart   # حساب أوقات الصلاة (adhan + geolocator)
  data/
    adhkar_data.dart             # بيانات الأذكار المبدئية
    tasbih_data.dart             # بيانات التسبيح المبدئية
  widgets/
    big_action_button.dart       # زر دائري كبير (استغفار/تسبيح)
    root_shell.dart              # التنقل السفلي الرئيسي
  screens/
    splash_screen.dart
    auth/login_screen.dart
    home/home_screen.dart
    prayer/prayer_times_screen.dart
    istighfar/istighfar_screen.dart
    tasbih/tasbih_screen.dart
    adhkar/adhkar_list_screen.dart
    adhkar/adhkar_detail_screen.dart
    quran/quran_home_screen.dart
    settings/settings_screen.dart
  main.dart
```

## 📝 ملاحظة

لم يتم تشغيل `flutter pub get` أو بناء المشروع فعليًا في هذه البيئة (لا يوجد اتصال
شبكة أو SDK فلاتر مثبّت هنا)، لذا يُنصح بفتح المشروع في بيئة Flutter محلية، تشغيل
`flutter pub get`، ثم تجربة الشاشات وتعديل أي تفاصيل بصرية حسب الحاجة.
