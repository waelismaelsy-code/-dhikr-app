import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/root_shell.dart';

/// شاشة تسجيل الدخول: Google / Apple / بريد إلكتروني / متابعة كضيف.
/// ملاحظة تنفيذية: منطق Firebase Auth الفعلي (google_sign_in, sign_in_with_apple,
/// FirebaseAuth.instance.signInWithCredential...) يُضاف هنا بعد ربط مشروع Firebase
/// الخاص بالمستخدم (ملفات google-services.json / GoogleService-Info.plist).
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void _goToApp(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const RootShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.nights_stay_rounded, color: AppColors.emerald, size: 64),
              const SizedBox(height: 16),
              const Text(
                'مرحبًا بك في ذكر',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'ابدأ رحلتك اليومية مع الصلاة والذكر والقرآن',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.grey, fontSize: 14),
              ),
              const Spacer(),
              _AuthButton(
                icon: Icons.g_mobiledata_rounded,
                label: 'المتابعة عبر Google',
                background: AppColors.white,
                foreground: AppColors.black,
                border: AppColors.greyLight,
                onTap: () => _goToApp(context), // TODO: ربط google_sign_in
              ),
              const SizedBox(height: 14),
              _AuthButton(
                icon: Icons.apple_rounded,
                label: 'المتابعة عبر Apple',
                background: AppColors.black,
                foreground: AppColors.white,
                onTap: () => _goToApp(context), // TODO: ربط sign_in_with_apple
              ),
              const SizedBox(height: 14),
              _AuthButton(
                icon: Icons.email_rounded,
                label: 'المتابعة بالبريد الإلكتروني',
                background: AppColors.emerald,
                foreground: AppColors.white,
                onTap: () => _goToApp(context), // TODO: نموذج بريد/كلمة مرور
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => _goToApp(context),
                child: const Text(
                  'المتابعة كضيف',
                  style: TextStyle(color: AppColors.grey, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;
  final Color? border;
  final VoidCallback onTap;

  const _AuthButton({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: foreground),
        label: Text(
          label,
          style: TextStyle(color: foreground, fontWeight: FontWeight.w700, fontSize: 15),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: background,
          side: BorderSide(color: border ?? background),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
    );
  }
}
