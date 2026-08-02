/// أسماء الصلوات الخمس بالإضافة إلى الشروق
enum PrayerName { fajr, sunrise, dhuhr, asr, maghrib, isha }

extension PrayerNameX on PrayerName {
  String get arabicName {
    switch (this) {
      case PrayerName.fajr:
        return 'الفجر';
      case PrayerName.sunrise:
        return 'الشروق';
      case PrayerName.dhuhr:
        return 'الظهر';
      case PrayerName.asr:
        return 'العصر';
      case PrayerName.maghrib:
        return 'المغرب';
      case PrayerName.isha:
        return 'العشاء';
    }
  }
}

class PrayerTimeEntry {
  final PrayerName name;
  final DateTime time;
  bool notificationsEnabled;
  bool? prayed; // null = لم يُسأل بعد، true = صلى، false = لم يصلِ

  PrayerTimeEntry({
    required this.name,
    required this.time,
    this.notificationsEnabled = true,
    this.prayed,
  });
}

/// عنصر تسبيح (سبحان الله، الحمد لله ...)
class TasbihItem {
  final String id;
  final String arabicText;
  final String transliteration;
  final int defaultTarget;

  const TasbihItem({
    required this.id,
    required this.arabicText,
    required this.transliteration,
    this.defaultTarget = 33,
  });
}

/// ذكر مفرد ضمن مجموعة (مثل أذكار الصباح)
class DhikrEntry {
  final String text;
  final int repeatCount;
  final String? note;

  const DhikrEntry({
    required this.text,
    required this.repeatCount,
    this.note,
  });
}

/// مجموعة أذكار كاملة (صباح / مساء / نوم ...)
class AdhkarCategory {
  final String id;
  final String title;
  final String icon; // اسم أيقونة أو مسار svg
  final List<DhikrEntry> items;

  const AdhkarCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.items,
  });
}

/// تحدٍ إيماني يومي أو أسبوعي
class Challenge {
  final String id;
  final String title;
  final String description;
  final int targetValue;
  int currentValue;
  final String badgeIcon;
  bool completed;

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.targetValue,
    this.currentValue = 0,
    required this.badgeIcon,
    this.completed = false,
  });

  double get progress => (currentValue / targetValue).clamp(0, 1);
}

/// شارة إنجاز يحصل عليها المستخدم
class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final DateTime? unlockedAt;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.unlockedAt,
  });

  bool get isUnlocked => unlockedAt != null;
}

/// إحصائيات المستخدم اليومية (تُخزَّن محليًا في Hive وتُزامَن مع Firestore)
class DailyStats {
  final DateTime date;
  int prayersCompleted;
  int istighfarCount;
  int tasbihCount;

  DailyStats({
    required this.date,
    this.prayersCompleted = 0,
    this.istighfarCount = 0,
    this.tasbihCount = 0,
  });
}
