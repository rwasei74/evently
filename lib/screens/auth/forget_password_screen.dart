import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_strings.dart';
import '../../core/widgets/custom_button.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  bool _isLoading = false;

  void _onResetPassword() {
    setState(() {
      _isLoading = true;
    });
    // Placeholder for reset password action
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              Provider.of<AppConfigProvider>(context, listen: false)
                          .locale
                          .languageCode ==
                      'ar'
                  ? 'تم إرسال رابط إعادة تعيين كلمة المرور'
                  : 'Password reset link sent successfully',
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);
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
                  height: MediaQuery.of(context).size.height * 0.42,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback to the other variant if one path differs
                    return Image.asset(
                      isDark
                          ? AppAssets.forgetPasswordLight
                          : AppAssets.forgetPasswordDark,
                      height: MediaQuery.of(context).size.height * 0.42,
                      fit: BoxFit.contain,
                    );
                  },
                ),
              ),

              const Spacer(),

              // 3. Reset Password Button
              CustomButton(
                text: AppStrings.get('resetPassword', lang),
                onPressed: _onResetPassword,
                isLoading: _isLoading,
                height: 54,
                borderRadius: 16,
                backgroundColor: primaryColor,
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
