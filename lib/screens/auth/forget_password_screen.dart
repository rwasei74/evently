import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _onResetPassword() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final lang = Provider.of<AppConfigProvider>(context, listen: false)
        .locale
        .languageCode;

    final success = await authProvider.resetPassword(_emailController.text);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            lang == 'ar'
                ? 'تم إرسال رابط إعادة تعيين كلمة المرور على بريدك'
                : 'Password reset link sent to your email',
          ),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authProvider.errorMessage ?? 'حدث خطأ'),
          backgroundColor: AppColors.lightRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final isDark = configProvider.isDarkMode;
    final lang = configProvider.locale.languageCode;

    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final titleColor =
        isDark ? AppColors.white : AppColors.lightPrimary;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // 1. Top Bar: Back Button | Centered Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back Button
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          border: Border.all(color: primaryColor, width: 1.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 16,
                          color: primaryColor,
                        ),
                      ),
                    ),

                    // Title in center
                    Text(
                      AppStrings.get('forgetPassword', lang),
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),

                    // Dummy spacer to balance row
                    const SizedBox(width: 38, height: 38),
                  ],
                ),

                const Spacer(),

                // 2. Illustration Image
                Center(
                  child: Image.asset(
                    isDark
                        ? AppAssets.forgetPasswordDark
                        : AppAssets.forgetPasswordLight,
                    height: MediaQuery.of(context).size.height * 0.35,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        isDark
                            ? AppAssets.forgetPasswordLight
                            : AppAssets.forgetPasswordDark,
                        height: MediaQuery.of(context).size.height * 0.35,
                        fit: BoxFit.contain,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 32),

                // 3. Email Field
                CustomTextField(
                  controller: _emailController,
                  hintText: AppStrings.get('enterYourEmail', lang),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _onResetPassword(),
                  prefixIcon: const Icon(
                    Icons.mail_outline_rounded,
                    size: 22,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppStrings.get('enterYourEmail', lang);
                    }
                    final emailRegex = RegExp(
                      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
                    );
                    if (!emailRegex.hasMatch(value.trim())) {
                      return lang == 'ar'
                          ? 'البريد الإلكتروني غير صالح'
                          : 'Invalid email address';
                    }
                    return null;
                  },
                ),

                const Spacer(),

                // 4. Reset Password Button
                CustomButton(
                  text: AppStrings.get('resetPassword', lang),
                  onPressed: _onResetPassword,
                  isLoading: authProvider.isLoading,
                  height: 54,
                  borderRadius: 16,
                  backgroundColor: primaryColor,
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
