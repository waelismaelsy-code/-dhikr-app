import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';
import '../models/app_models.dart';

/// خدمة حساب أوقات الصلاة بناءً على موقع المستخدم.
/// تعتمد على مكتبة adhan (تطبيق موثوق لعدة طرق حساب فلكية).
class PrayerTimesService {
  /// يطلب صلاحية الموقع ويعيد الإحداثيات الحالية.
  static Future<Position> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('خدمة الموقع غير مفعّلة على الجهاز');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('تم رفض إذن الوصول للموقع');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception('إذن الموقع مرفوض بشكل دائم، فعّله من إعدادات الجهاز');
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.medium,
    );
  }

  static CalculationMethod methodFromKey(String key) {
    switch (key) {
      case 'MuslimWorldLeague':
        return CalculationMethod.muslim_world_league;
      case 'Egyptian':
        return CalculationMethod.egyptian;
      case 'Karachi':
        return CalculationMethod.karachi;
      case 'UmmAlQura':
        return CalculationMethod.umm_al_qura;
      case 'NorthAmerica':
        return CalculationMethod.north_america;
      default:
        return CalculationMethod.muslim_world_league;
    }
  }

  /// يحسب أوقات الصلاة الخمس + الشروق لليوم الحالي عند إحداثيات معيّنة.
  static List<PrayerTimeEntry> calculateToday({
    required double latitude,
    required double longitude,
    String calculationMethodKey = 'MuslimWorldLeague',
  }) {
    final coordinates = Coordinates(latitude, longitude);
    final params = methodFromKey(calculationMethodKey).getParameters();
    final today = DateComponents.from(DateTime.now());
    final prayerTimes = PrayerTimes(coordinates, today, params);

    return [
      PrayerTimeEntry(name: PrayerName.fajr, time: prayerTimes.fajr),
      PrayerTimeEntry(name: PrayerName.sunrise, time: prayerTimes.sunrise),
      PrayerTimeEntry(name: PrayerName.dhuhr, time: prayerTimes.dhuhr),
      PrayerTimeEntry(name: PrayerName.asr, time: prayerTimes.asr),
      PrayerTimeEntry(name: PrayerName.maghrib, time: prayerTimes.maghrib),
      PrayerTimeEntry(name: PrayerName.isha, time: prayerTimes.isha),
    ];
  }

  /// يعيد الصلاة القادمة والوقت المتبقي لها.
  static (PrayerTimeEntry, Duration) nextPrayer(List<PrayerTimeEntry> today) {
    final now = DateTime.now();
    for (final p in today) {
      if (p.name == PrayerName.sunrise) continue; // الشروق ليست صلاة
      if (p.time.isAfter(now)) {
        return (p, p.time.difference(now));
      }
    }
    // إن انتهت كل صلوات اليوم، أعد فجر الغد (تقريبي: أعد أول صلاة كإشارة للمستخدم)
    final fajr = today.firstWhere((p) => p.name == PrayerName.fajr);
    final tomorrowFajr = fajr.time.add(const Duration(days: 1));
    return (
      PrayerTimeEntry(name: PrayerName.fajr, time: tomorrowFajr),
      tomorrowFajr.difference(now),
    );
  }
}
