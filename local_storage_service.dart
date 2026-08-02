import 'package:hive_flutter/hive_flutter.dart';

/// خدمة التخزين المحلي - تجعل معظم ميزات التطبيق تعمل بدون إنترنت.
/// تُستخدم صناديق Hive بسيطة (key-value) لسهولة المزامنة لاحقًا مع Firestore.
class LocalStorageService {
  static const String statsBox = 'stats_box';
  static const String settingsBox = 'settings_box';
  static const String adhkarProgressBox = 'adhkar_progress_box';
  static const String challengesBox = 'challenges_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(statsBox),
      Hive.openBox(settingsBox),
      Hive.openBox(adhkarProgressBox),
      Hive.openBox(challengesBox),
    ]);
  }

  // ----- الإحصائيات اليومية -----
  static String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  static Box get _stats => Hive.box(statsBox);

  static int getIstighfarCount() => _stats.get('istighfar_${_todayKey()}', defaultValue: 0) as int;

  static Future<void> incrementIstighfar() async {
    final key = 'istighfar_${_todayKey()}';
    await _stats.put(key, getIstighfarCount() + 1);
  }

  static int getTasbihCount(String tasbihId) =>
      _stats.get('tasbih_${tasbihId}_${_todayKey()}', defaultValue: 0) as int;

  static Future<void> incrementTasbih(String tasbihId) async {
    final key = 'tasbih_${tasbihId}_${_todayKey()}';
    await _stats.put(key, getTasbihCount(tasbihId) + 1);
  }

  static Future<void> resetTasbih(String tasbihId) async {
    final key = 'tasbih_${tasbihId}_${_todayKey()}';
    await _stats.put(key, 0);
  }

  static Future<void> markPrayer(String prayerId, bool prayed) async {
    await _stats.put('prayer_${prayerId}_${_todayKey()}', prayed);
  }

  static bool? getPrayerStatus(String prayerId) =>
      _stats.get('prayer_${prayerId}_${_todayKey()}') as bool?;

  // ----- الإعدادات -----
  static Box get _settings => Hive.box(settingsBox);

  static String getCalculationMethod() =>
      _settings.get('calc_method', defaultValue: 'MuslimWorldLeague') as String;

  static Future<void> setCalculationMethod(String method) async {
    await _settings.put('calc_method', method);
  }

  static bool isDarkMode() => _settings.get('dark_mode', defaultValue: false) as bool;

  static Future<void> setDarkMode(bool value) async {
    await _settings.put('dark_mode', value);
  }

  static String getLocale() => _settings.get('locale', defaultValue: 'ar') as String;

  static Future<void> setLocale(String code) async {
    await _settings.put('locale', code);
  }

  // ----- تقدم الأذكار (تصفير يومي) -----
  static Box get _adhkar => Hive.box(adhkarProgressBox);

  static int getDhikrProgress(String categoryId, int itemIndex) =>
      _adhkar.get('${_todayKey()}_${categoryId}_$itemIndex', defaultValue: 0) as int;

  static Future<void> setDhikrProgress(String categoryId, int itemIndex, int value) async {
    await _adhkar.put('${_todayKey()}_${categoryId}_$itemIndex', value);
  }
}
