import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// شاشة فهرس القرآن. لعرض النص الفعلي للسور والتلاوة الصوتية،
/// يُنصح باستخدام API مثل alquran.cloud أو mp3quran.net، وتخزين
/// السور المحمّلة محليًا (عبر path_provider) لدعم الاستماع دون اتصال.
class QuranHomeScreen extends StatefulWidget {
  const QuranHomeScreen({super.key});

  @override
  State<QuranHomeScreen> createState() => _QuranHomeScreenState();
}

class _QuranHomeScreenState extends State<QuranHomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  // بيانات تجريبية للفهرس - تُستبدل ببيانات كاملة (114 سورة) من ملف JSON محلي
  static const _surahs = [
    (1, 'الفاتحة', 7, 'مكية'),
    (2, 'البقرة', 286, 'مدنية'),
    (3, 'آل عمران', 200, 'مدنية'),
    (4, 'النساء', 176, 'مدنية'),
    (18, 'الكهف', 110, 'مكية'),
    (36, 'يس', 83, 'مكية'),
    (55, 'الرحمن', 78, 'مدنية'),
    (67, 'الملك', 30, 'مكية'),
    (112, 'الإخلاص', 4, 'مكية'),
    (113, 'الفلق', 5, 'مكية'),
    (114, 'الناس', 6, 'مكية'),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _surahs.where((s) => s.$2.contains(_query)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('القرآن الكريم')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              textAlign: TextAlign.right,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'ابحث عن سورة...',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: AppColors.offWhite,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.emeraldGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.bookmark_rounded, color: AppColors.gold),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text('آخر موضع قراءة: سورة الكهف - آية 12',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final s = filtered[i];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: AppColors.emeraldSurface,
                    child: Text('${s.$1}',
                        style: const TextStyle(color: AppColors.emerald, fontSize: 12)),
                  ),
                  title: Text(s.$2, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${s.$4} · ${s.$3} آية'),
                  trailing: const Icon(Icons.play_circle_outline_rounded, color: AppColors.gold),
                  onTap: () {
                    // TODO: افتح شاشة قراءة السورة + تشغيل التلاوة عبر just_audio
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
