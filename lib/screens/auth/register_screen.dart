import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _onSignUp() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final success = await authProvider.register(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authProvider.errorMessage ?? 'حدث خطأ'),
          backgroundColor: AppColors.lightRed,
        ),
      );
    }
  }

  void _onGoogleSignUp() {
    // TODO: Google Sign-In (يحتاج إضافة google_sign_in package)
  }

  void _onLogin() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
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
    final subtextColor =
        isDark ? AppColors.darkSecText : AppColors.lightMainText;
    final dividerLineColor =
        isDark ? AppColors.darkStroke : const Color(0xFFE5E9F2);
    final googleBtnBg =
        isDark ? AppColors.darkInputs : AppColors.lightInputs;
    final googleBtnBorder =
        isDark ? AppColors.darkStroke : const Color(0xFFF0F0F0);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),

                  // 1. Logo at Top Center
                  Center(
                    child: Image.asset(
                      AppAssets.logo,
                      height: 32,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 2. Title
                  Text(
                    AppStrings.get('createYourAccount', lang),
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: titleColor,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 3. Name Field
                  CustomTextField(
                    controller: _nameController,
                    hintText: AppStrings.get('enterYourName', lang),
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    prefixIcon: const Icon(
                      Icons.person_outline_rounded,
                      size: 22,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.get('enterYourName', lang);
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  // 4. Email Field
                  CustomTextField(
                    controller: _emailController,
                    hintText: AppStrings.get('enterYourEmail', lang),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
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

                  const SizedBox(height: 14),

                  // 5. Password Field
                  CustomTextField(
                    controller: _passwordController,
                    hintText: AppStrings.get('enterYourPassword', lang),
                    obscureText: _isPasswordObscured,
                    textInputAction: TextInputAction.next,
                    prefixIcon: const Icon(
                      Icons.lock_outline_rounded,
                      size: 22,
                    ),
                    suffixIcon: IconButton(
                      splashRadius: 20,
                      icon: Icon(
                        _isPasswordObscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 22,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordObscured = !_isPasswordObscured;
                        });
                      },
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.get('enterYourPassword', lang);
                      }
                      if (value.length < 6) {
                        return lang == 'ar'
                            ? 'كلمة المرور يجب أن لا تقل عن 6 أحرف'
                            : 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  // 6. Confirm Password Field
                  CustomTextField(
                    controller: _confirmPasswordController,
                    hintText: AppStrings.get('confirmYourPassword', lang),
                    obscureText: _isConfirmPasswordObscured,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _onSignUp(),
                    prefixIcon: const Icon(
                      Icons.lock_outline_rounded,
                      size: 22,
                    ),
                    suffixIcon: IconButton(
                      splashRadius: 20,
                      icon: Icon(
                        _isConfirmPasswordObscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 22,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordObscured =
                              !_isConfirmPasswordObscured;
                        });
                      },
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.get('confirmYourPassword', lang);
                      }
                      if (value != _passwordController.text) {
                        return lang == 'ar'
                            ? 'كلمات المرور غير متطابقة'
                            : 'Passwords do not match';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // 7. Sign up Button
                  CustomButton(
                    text: AppStrings.get('signUp', lang),
                    onPressed: _onSignUp,
                    isLoading: authProvider.isLoading,
                    height: 54,
                    borderRadius: 16,
                    backgroundColor: primaryColor,
                  ),

                  const SizedBox(height: 18),

                  // 8. Already have an account? Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.get('alreadyHaveAccount', lang),
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: subtextColor,
                        ),
                      ),
                      InkWell(
                        onTap: _onLogin,
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          child: Text(
                            AppStrings.get('login', lang),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: primaryColor,
                              decoration: TextDecoration.underline,
                              decorationColor: primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // 9. Divider with "Or"
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: dividerLineColor,
                          thickness: 1.2,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          AppStrings.get('or', lang),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: primaryColor,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: dividerLineColor,
                          thickness: 1.2,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 10. Sign up with Google Button
                  SizedBox(
                    height: 54,
                    child: OutlinedButton(
                      onPressed: _onGoogleSignUp,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: googleBtnBg,
                        side: BorderSide(
                          color: googleBtnBorder,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.googleIcon,
                            width: 24,
                            height: 24,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.g_mobiledata_rounded,
                                size: 28,
                                color: AppColors.lightPrimary,
                              );
                            },
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppStrings.get('signUpWithGoogle', lang),
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
