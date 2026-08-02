import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/app_models.dart';
import '../../services/local_storage_service.dart';

class AdhkarDetailScreen extends StatefulWidget {
  final AdhkarCategory category;
  const AdhkarDetailScreen({super.key, required this.category});

  @override
  State<AdhkarDetailScreen> createState() => _AdhkarDetailScreenState();
}

class _AdhkarDetailScreenState extends State<AdhkarDetailScreen> {
  late List<int> _progress;

  @override
  void initState() {
    super.initState();
    _progress = List.generate(
      widget.category.items.length,
      (i) => LocalStorageService.getDhikrProgress(widget.category.id, i),
    );
  }

  Future<void> _tap(int index) async {
    final entry = widget.category.items[index];
    if (_progress[index] >= entry.repeatCount) return;
    final newValue = _progress[index] + 1;
    await LocalStorageService.setDhikrProgress(widget.category.id, index, newValue);
    setState(() => _progress[index] = newValue);
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _progress
        .asMap()
        .entries
        .where((e) => e.value >= widget.category.items[e.key].repeatCount)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: LinearProgressIndicator(
            value: completedCount / widget.category.items.length,
            backgroundColor: AppColors.greyLight,
            valueColor: const AlwaysStoppedAnimation(AppColors.emerald),
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: widget.category.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, i) {
          final entry = widget.category.items[i];
          final done = _progress[i] >= entry.repeatCount;

          return InkWell(
            onTap: () => _tap(i),
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: done ? AppColors.emeraldSurface : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: done ? AppColors.emerald : AppColors.greyLight),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      entry.text,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        decoration: done ? TextDecoration.none : TextDecoration.none,
                        color: done ? AppColors.emeraldDark : AppColors.black,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: done ? AppColors.emerald : AppColors.greyLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      done ? '✓' : '${_progress[i]}/${entry.repeatCount}',
                      style: TextStyle(
                        color: done ? Colors.white : AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
