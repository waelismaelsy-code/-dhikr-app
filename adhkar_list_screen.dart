import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/adhkar_data.dart';
import 'adhkar_detail_screen.dart';

class AdhkarListScreen extends StatelessWidget {
  const AdhkarListScreen({super.key});

  static const _icons = {
    'sunrise': Icons.wb_twighlight_rounded,
    'sunset': Icons.nightlight_round,
    'moon': Icons.bedtime_rounded,
    'alarm': Icons.alarm_rounded,
    'mosque': Icons.mosque_rounded,
    'food': Icons.restaurant_rounded,
    'travel': Icons.flight_rounded,
    'home': Icons.home_rounded,
    'water': Icons.water_drop_rounded,
    'sparkles': Icons.auto_awesome_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأذكار')),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1.1,
        ),
        itemCount: adhkarCategories.length,
        itemBuilder: (context, i) {
          final cat = adhkarCategories[i];
          return InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AdhkarDetailScreen(category: cat)),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.greyLight),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldSurface,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(_icons[cat.icon] ?? Icons.self_improvement_rounded,
                        color: AppColors.emerald),
                  ),
                  const Spacer(),
                  Text(cat.title,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text('${cat.items.length} أذكار',
                      style: const TextStyle(color: AppColors.grey, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
