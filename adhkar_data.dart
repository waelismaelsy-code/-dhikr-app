import '../models/app_models.dart';

/// بيانات أذكار مبدئية لكل تصنيف. يُنصح لاحقًا بنقل هذا إلى
/// assets/data/adhkar.json وتحميله ديناميكيًا لسهولة التحديث والتوسعة
/// دون الحاجة لإصدار تحديث للتطبيق (يمكن تخزينه أيضًا في Firestore).
final List<AdhkarCategory> adhkarCategories = [
  AdhkarCategory(
    id: 'morning',
    title: 'أذكار الصباح',
    icon: 'sunrise',
    items: const [
      DhikrEntry(text: 'أصبحنا وأصبح الملك لله، والحمد لله...', repeatCount: 1),
      DhikrEntry(text: 'اللهم بك أصبحنا، وبك أمسينا...', repeatCount: 1),
      DhikrEntry(text: 'سبحان الله وبحمده', repeatCount: 100),
      DhikrEntry(text: 'أستغفر الله وأتوب إليه', repeatCount: 100),
    ],
  ),
  AdhkarCategory(
    id: 'evening',
    title: 'أذكار المساء',
    icon: 'sunset',
    items: const [
      DhikrEntry(text: 'أمسينا وأمسى الملك لله، والحمد لله...', repeatCount: 1),
      DhikrEntry(text: 'اللهم بك أمسينا، وبك أصبحنا...', repeatCount: 1),
      DhikrEntry(text: 'سبحان الله وبحمده', repeatCount: 100),
    ],
  ),
  AdhkarCategory(
    id: 'sleep',
    title: 'أذكار النوم',
    icon: 'moon',
    items: const [
      DhikrEntry(text: 'باسمك اللهم أموت وأحيا', repeatCount: 1),
      DhikrEntry(text: 'آية الكرسي', repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'waking',
    title: 'أذكار الاستيقاظ',
    icon: 'alarm',
    items: const [
      DhikrEntry(
          text: 'الحمد لله الذي أحيانا بعد ما أماتنا وإليه النشور', repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'mosque',
    title: 'أذكار المسجد',
    icon: 'mosque',
    items: const [
      DhikrEntry(text: 'اللهم افتح لي أبواب رحمتك (عند الدخول)', repeatCount: 1),
      DhikrEntry(text: 'اللهم إني أسألك من فضلك (عند الخروج)', repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'food',
    title: 'أذكار الطعام',
    icon: 'food',
    items: const [
      DhikrEntry(text: 'بسم الله (عند البدء)', repeatCount: 1),
      DhikrEntry(text: 'الحمد لله الذي أطعمني هذا (عند الانتهاء)', repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'travel',
    title: 'أذكار السفر',
    icon: 'travel',
    items: const [
      DhikrEntry(text: 'سبحان الذي سخر لنا هذا وما كنا له مقرنين', repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'home',
    title: 'أذكار المنزل',
    icon: 'home',
    items: const [
      DhikrEntry(text: 'بسم الله ولجنا وبسم الله خرجنا (عند الدخول)', repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'wudu',
    title: 'أذكار الوضوء',
    icon: 'water',
    items: const [
      DhikrEntry(text: 'بسم الله (عند البدء)', repeatCount: 1),
      DhikrEntry(
          text: 'أشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله (عند الانتهاء)',
          repeatCount: 1),
    ],
  ),
  AdhkarCategory(
    id: 'misc',
    title: 'أذكار متنوعة',
    icon: 'sparkles',
    items: const [
      DhikrEntry(text: 'لا إله إلا أنت سبحانك إني كنت من الظالمين', repeatCount: 1),
    ],
  ),
];
