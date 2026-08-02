import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../models/app_models.dart';
import '../../services/prayer_times_service.dart';
import '../../services/local_storage_service.dart';
import '../istighfar/istighfar_screen.dart';
import '../tasbih/tasbih_screen.dart';
import '../adhkar/adhkar_list_screen.dart';
import '../quran/quran_home_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PrayerTimeEntry>? _todayPrayers;
  (PrayerTimeEntry, Duration)? _next;
  Timer? _timer;
  String? _locationError;

  @override
  void initState() {
    super.initState();
    _loadPrayerTimes();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _tick());
  }

  Future<void> _loadPrayerTimes() async {
    try {
      final pos = await PrayerTimesService.getCurrentPosition();
      final prayers = PrayerTimesService.calculateToday(
        latitude: pos.latitude,
        longitude: pos.longitude,
        calculationMethodKey: LocalStorageService.getCalculationMethod(),
      );
      setState(() {
        _todayPrayers = prayers;
        _next = PrayerTimesService.nextPrayer(prayers);
      });
    } catch (e) {
      setState(() => _locationError = e.toString());
    }
  }

  void _tick() {
    if (_todayPrayers == null) return;
    setState(() => _next = PrayerTimesService.nextPrayer(_todayPrayers!));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hijri = HijriCalendar.now();
    final gregorian = DateFormat('EEEE، d MMMM yyyy', 'ar').format(DateTime.now());

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadPrayerTimes,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              _Header(gregorianDate: gregorian, hijriDate: hijri.toFormat('d MMMM yyyy')),
              const SizedBox(height: 20),
              _NextPrayerCard(next: _next, error: _locationError, onRetry: _loadPrayerTimes),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _QuickActionCard(
                      title: 'الاستغفار',
                      subtitle: 'استغفر الله',
                      icon: Icons.favorite_rounded,
                      color: AppColors.emerald,
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const IstighfarScreen())),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _QuickActionCard(
                      title: 'التسبيح',
                      subtitle: 'سبحان الله',
                      icon: Icons.auto_awesome_rounded,
                      color: AppColors.gold,
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const TasbihScreen())),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _QuickActionCard(
                      title: 'الأذكار',
                      subtitle: 'صباح ومساء',
                      icon: Icons.self_improvement_rounded,
                      color: AppColors.emeraldDark,
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const AdhkarListScreen())),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _QuickActionCard(
                      title: 'القرآن',
                      subtitle: 'اقرأ أو استمع',
                      icon: Icons.menu_book_rounded,
                      color: AppColors.goldDark,
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const QuranHomeScreen())),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const _TodayStats(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String gregorianDate;
  final String hijriDate;
  const _Header({required this.gregorianDate, required this.hijriDate});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('السلام عليكم 👋',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(gregorianDate, style: const TextStyle(color: AppColors.grey, fontSize: 13)),
              Text('$hijriDate هـ', style: const TextStyle(color: AppColors.grey, fontSize: 13)),
            ],
          ),
        ),
        const CircleAvatar(
          radius: 22,
          backgroundColor: AppColors.emeraldSurface,
          child: Icon(Icons.person_rounded, color: AppColors.emerald),
        ),
      ],
    );
  }
}

class _NextPrayerCard extends StatelessWidget {
  final (PrayerTimeEntry, Duration)? next;
  final String? error;
  final VoidCallback onRetry;

  const _NextPrayerCard({required this.next, required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.emeraldGradient,
        borderRadius: BorderRadius.circular(28),
      ),
      child: error != null
          ? Column(
              children: [
                const Icon(Icons.location_off_rounded, color: Colors.white70, size: 32),
                const SizedBox(height: 8),
                const Text('تعذّر تحديد الموقع لحساب أوقات الصلاة',
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: onRetry,
                  child: const Text('إعادة المحاولة', style: TextStyle(color: AppColors.gold)),
                ),
              ],
            )
          : next == null
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                )
              : Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('الصلاة القادمة',
                              style: TextStyle(color: Colors.white70, fontSize: 13)),
                          const SizedBox(height: 6),
                          Text(next!.$1.name.arabicName,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 6),
                          Text(
                            DateFormat('h:mm a', 'ar').format(next!.$1.time),
                            style: const TextStyle(color: AppColors.gold, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    _CountdownBadge(duration: next!.$2),
                  ],
                ),
    );
  }
}

class _CountdownBadge extends StatelessWidget {
  final Duration duration;
  const _CountdownBadge({required this.duration});

  @override
  Widget build(BuildContext context) {
    final h = duration.inHours;
    final m = duration.inMinutes % 60;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        h > 0 ? '$h س $m د' : '$m د',
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.greyLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            const SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(color: AppColors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _TodayStats extends StatelessWidget {
  const _TodayStats();

  @override
  Widget build(BuildContext context) {
    final istighfar = LocalStorageService.getIstighfarCount();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.emeraldSurface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('إحصائيات اليوم', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _StatChip(label: 'استغفار', value: '$istighfar'),
              _StatChip(label: 'تسبيح', value: '—'),
              _StatChip(label: 'صلوات', value: '0/5'),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.emeraldDark)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: AppColors.grey, fontSize: 12)),
      ],
    );
  }
}
