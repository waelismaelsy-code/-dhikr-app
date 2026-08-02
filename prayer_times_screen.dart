import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../models/app_models.dart';
import '../../services/prayer_times_service.dart';
import '../../services/local_storage_service.dart';

class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  List<PrayerTimeEntry>? _prayers;
  String? _error;
  final Map<PrayerName, bool> _notifEnabled = {
    for (final p in PrayerName.values) p: true,
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final pos = await PrayerTimesService.getCurrentPosition();
      final prayers = PrayerTimesService.calculateToday(
        latitude: pos.latitude,
        longitude: pos.longitude,
        calculationMethodKey: LocalStorageService.getCalculationMethod(),
      );
      setState(() {
        _prayers = prayers;
        _error = null;
      });
    } catch (e) {
      setState(() => _error = e.toString());
    }
  }

  void _askDidYouPray(PrayerTimeEntry prayer) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _PrayedSheet(
        prayer: prayer,
        onAnswer: (prayed) {
          LocalStorageService.markPrayer(prayer.name.name, prayed);
          setState(() => prayer.prayed = prayed);
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أوقات الصلاة')),
      body: _error != null
          ? _ErrorState(message: _error!, onRetry: _load)
          : _prayers == null
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: _prayers!.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final p = _prayers![i];
                      final isPast = p.time.isBefore(DateTime.now());
                      final isPrayerProper = p.name != PrayerName.sunrise;

                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.greyLight),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.emeraldSurface,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(Icons.mosque_rounded, color: AppColors.emerald),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.name.arabicName,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700, fontSize: 16)),
                                  const SizedBox(height: 2),
                                  Text(DateFormat('h:mm a', 'ar').format(p.time),
                                      style: const TextStyle(color: AppColors.grey)),
                                ],
                              ),
                            ),
                            if (isPrayerProper && isPast)
                              IconButton(
                                onPressed: () => _askDidYouPray(p),
                                icon: Icon(
                                  p.prayed == true
                                      ? Icons.check_circle_rounded
                                      : Icons.help_outline_rounded,
                                  color: p.prayed == true ? AppColors.success : AppColors.gold,
                                ),
                              ),
                            if (isPrayerProper)
                              Switch(
                                value: _notifEnabled[p.name] ?? true,
                                activeColor: AppColors.emerald,
                                onChanged: (v) => setState(() => _notifEnabled[p.name] = v),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}

class _PrayedSheet extends StatelessWidget {
  final PrayerTimeEntry prayer;
  final void Function(bool) onAnswer;
  const _PrayedSheet({required this.prayer, required this.onAnswer});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('هل صليت ${prayer.name.arabicName}؟',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => onAnswer(true),
                  child: const Text('نعم'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => onAnswer(false),
                  child: const Text('ليس بعد'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.location_off_rounded, size: 48, color: AppColors.grey),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: const Text('إعادة المحاولة')),
          ],
        ),
      ),
    );
  }
}
