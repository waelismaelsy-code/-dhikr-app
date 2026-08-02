import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../services/local_storage_service.dart';
import '../../widgets/big_action_button.dart';

class IstighfarScreen extends StatefulWidget {
  const IstighfarScreen({super.key});

  @override
  State<IstighfarScreen> createState() => _IstighfarScreenState();
}

class _IstighfarScreenState extends State<IstighfarScreen> {
  int _count = 0;
  int _target = 100;
  bool _celebrated = false;

  final _targets = const [33, 100, 500, 1000];

  @override
  void initState() {
    super.initState();
    _count = LocalStorageService.getIstighfarCount();
  }

  Future<void> _onPressed() async {
    await LocalStorageService.incrementIstighfar();
    setState(() => _count++);
    if (_count == _target && !_celebrated) {
      _celebrated = true;
      _showAchievement();
    }
  }

  void _showAchievement() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('🎉 بارك الله فيك'),
        content: Text('لقد أتممت هدفك اليوم: $_target استغفارًا'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('الحمد لله')),
        ],
      ),
    );
  }

  Future<void> _pickCustomTarget() async {
    final controller = TextEditingController();
    final value = await showDialog<int>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('هدف مخصص'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'مثال: 250'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, int.tryParse(controller.text)),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
    if (value != null && value > 0) {
      setState(() {
        _target = value;
        _celebrated = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_count / _target).clamp(0, 1).toDouble();

    return Scaffold(
      appBar: AppBar(title: const Text('الاستغفار')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Wrap(
                spacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  ..._targets.map((t) => ChoiceChip(
                        label: Text('$t'),
                        selected: _target == t,
                        selectedColor: AppColors.emerald,
                        labelStyle: TextStyle(
                            color: _target == t ? Colors.white : AppColors.black),
                        onSelected: (_) => setState(() {
                          _target = t;
                          _celebrated = false;
                        }),
                      )),
                  ActionChip(
                    label: const Text('مخصص'),
                    onPressed: _pickCustomTarget,
                  ),
                ],
              ),
              const Spacer(),
              Text('استغفر الله العظيم',
                  style: TextStyle(fontSize: 16, color: AppColors.grey)),
              const SizedBox(height: 28),
              SizedBox(
                width: 240,
                height: 240,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      height: 240,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 8,
                        backgroundColor: AppColors.greyLight,
                        valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                      ),
                    ),
                    BigActionButton(
                      label: '$_count\nاضغط',
                      size: 200,
                      onTap: _onPressed,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('$_count من $_target', style: const TextStyle(color: AppColors.grey)),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
