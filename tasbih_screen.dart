import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/tasbih_data.dart';
import '../../models/app_models.dart';
import '../../services/local_storage_service.dart';
import '../../widgets/big_action_button.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  late List<TasbihItem> _items;
  late TasbihItem _selected;
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _items = List.of(defaultTasbihItems);
    _selected = _items.first;
    _count = LocalStorageService.getTasbihCount(_selected.id);
  }

  void _select(TasbihItem item) {
    setState(() {
      _selected = item;
      _count = LocalStorageService.getTasbihCount(item.id);
    });
  }

  Future<void> _increment() async {
    await LocalStorageService.incrementTasbih(_selected.id);
    setState(() => _count++);
  }

  Future<void> _addCustomDhikr() async {
    final controller = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('ذكر مخصص'),
        content: TextField(
          controller: controller,
          textAlign: TextAlign.right,
          decoration: const InputDecoration(hintText: 'اكتب الذكر هنا'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
    if (text != null && text.isNotEmpty) {
      final custom = TasbihItem(
        id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
        arabicText: text,
        transliteration: '',
      );
      setState(() {
        _items.add(custom);
        _select(custom);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التسبيح')),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _items.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                if (i == _items.length) {
                  return ActionChip(
                    label: const Icon(Icons.add_rounded, size: 18),
                    onPressed: _addCustomDhikr,
                  );
                }
                final item = _items[i];
                final selected = item.id == _selected.id;
                return ChoiceChip(
                  label: Text(item.arabicText),
                  selected: selected,
                  selectedColor: AppColors.emerald,
                  labelStyle: TextStyle(color: selected ? Colors.white : AppColors.black),
                  onSelected: (_) => _select(item),
                );
              },
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _selected.arabicText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 36),
                  BigActionButton(
                    label: '$_count',
                    gradient: AppColors.goldGradient,
                    onTap: _increment,
                  ),
                  const SizedBox(height: 20),
                  TextButton.icon(
                    onPressed: () async {
                      await LocalStorageService.resetTasbih(_selected.id);
                      setState(() => _count = 0);
                    },
                    icon: const Icon(Icons.refresh_rounded, color: AppColors.grey),
                    label: const Text('إعادة العداد', style: TextStyle(color: AppColors.grey)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
