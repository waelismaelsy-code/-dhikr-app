import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../services/local_storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _darkMode = LocalStorageService.isDarkMode();
  late bool _notifications = true;
  late String _calcMethod = LocalStorageService.getCalculationMethod();
  late String _locale = LocalStorageService.getLocale();

  static const _methods = {
    'MuslimWorldLeague': 'رابطة العالم الإسلامي',
    'Egyptian': 'الهيئة المصرية العامة للمساحة',
    'UmmAlQura': 'أم القرى - مكة المكرمة',
    'Karachi': 'جامعة العلوم الإسلامية - كراتشي',
    'NorthAmerica': 'أمريكا الشمالية (ISNA)',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionTitle('العامة'),
          _SwitchTile(
            title: 'الوضع الداكن',
            icon: Icons.dark_mode_rounded,
            value: _darkMode,
            onChanged: (v) {
              setState(() => _darkMode = v);
              LocalStorageService.setDarkMode(v);
              // TODO: أعد بناء MaterialApp بالثيم الجديد عبر state management (Riverpod)
            },
          ),
          _SwitchTile(
            title: 'الإشعارات',
            icon: Icons.notifications_rounded,
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          ListTile(
            leading: const Icon(Icons.language_rounded, color: AppColors.emerald),
            title: const Text('اللغة'),
            trailing: DropdownButton<String>(
              value: _locale,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (v) {
                if (v == null) return;
                setState(() => _locale = v);
                LocalStorageService.setLocale(v);
              },
            ),
          ),
          const SizedBox(height: 24),
          _SectionTitle('الصلاة'),
          ListTile(
            leading: const Icon(Icons.calculate_rounded, color: AppColors.emerald),
            title: const Text('طريقة حساب أوقات الصلاة'),
            subtitle: Text(_methods[_calcMethod] ?? ''),
            onTap: () async {
              final selected = await showModalBottomSheet<String>(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                builder: (_) => ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  children: _methods.entries
                      .map((e) => ListTile(
                            title: Text(e.value),
                            trailing: e.key == _calcMethod
                                ? const Icon(Icons.check_rounded, color: AppColors.emerald)
                                : null,
                            onTap: () => Navigator.pop(context, e.key),
                          ))
                      .toList(),
                ),
              );
              if (selected != null) {
                setState(() => _calcMethod = selected);
                await LocalStorageService.setCalculationMethod(selected);
              }
            },
          ),
          const SizedBox(height: 24),
          _SectionTitle('البيانات'),
          ListTile(
            leading: const Icon(Icons.backup_rounded, color: AppColors.emerald),
            title: const Text('نسخ احتياطي للبيانات'),
            subtitle: const Text('مزامنة مع الحساب السحابي (Firestore)'),
            onTap: () {
              // TODO: رفع صناديق Hive المحلية إلى Firestore تحت مسار users/{uid}
            },
          ),
          const SizedBox(height: 24),
          _SectionTitle('عن التطبيق'),
          const ListTile(
            leading: Icon(Icons.info_outline_rounded, color: AppColors.emerald),
            title: Text('الإصدار'),
            subtitle: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(text,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.grey, fontSize: 13)),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.title,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      secondary: Icon(icon, color: AppColors.emerald),
      title: Text(title),
      value: value,
      activeColor: AppColors.emerald,
      onChanged: onChanged,
    );
  }
}
