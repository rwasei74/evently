import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings.dart';
import '../../core/utils/app_text_styles.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_toggle_button.dart';

class PersonalizeScreen extends StatelessWidget {
  const PersonalizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);
    final isDark = configProvider.isDarkMode;
    final lang = configProvider.locale.languageCode;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Top Logo
              Center(
                child: Image.asset(
                  AppAssets.logo,
                  height: 36,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 16),

              // 2. Creative Illustration (switches based on Theme, stable fixed height)
              Expanded(
                child: Center(
                  child: Image.asset(
                    isDark
                        ? AppAssets.beingCreativeDark
                        : AppAssets.beingCreativeLight,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 3. Title
              Text(
                AppStrings.get('personalizeTitle', lang),
                style: AppTextStyles.heading20Bold(
                  color: isDark ? AppColors.white : AppColors.lightMainText,
                ),
                textAlign: TextAlign.start,
              ),

              const SizedBox(height: 10),

              // 4. Subtitle / Description
              Text(
                AppStrings.get('personalizeDescription', lang),
                style: AppTextStyles.body14Regular(
                  color: isDark
                      ? AppColors.darkSecText
                      : AppColors.lightSecText,
                ).copyWith(
                  height: 1.45,
                ),
                textAlign: TextAlign.start,
              ),

              const SizedBox(height: 24),

              // 5. Language Selector Row (fixed toggle width to prevent size shifts)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.get('language', lang),
                    style: AppTextStyles.body16SemiBold(
                      color: primaryColor,
                    ),
                  ),
                  CustomToggleButton<String>(
                    itemWidth: 70,
                    itemHeight: 36,
                    items: const [
                      CustomToggleItem(
                        value: 'en',
                        label: 'English',
                      ),
                      CustomToggleItem(
                        value: 'ar',
                        label: 'العربية',
                      ),
                    ],
                    selectedValue: lang,
                    onSelected: (selectedLang) {
                      configProvider.changeLanguage(selectedLang);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // 6. Theme Selector Row (fixed toggle width to prevent size shifts)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.get('theme', lang),
                    style: AppTextStyles.body16SemiBold(
                      color: primaryColor,
                    ),
                  ),
                  CustomToggleButton<ThemeMode>(
                    itemWidth: 44,
                    itemHeight: 36,
                    items: const [
                      CustomToggleItem(
                        value: ThemeMode.light,
                        icon: Icons.wb_sunny_rounded,
                      ),
                      CustomToggleItem(
                        value: ThemeMode.dark,
                        icon: Icons.nightlight_round,
                      ),
                    ],
                    selectedValue: configProvider.themeMode,
                    onSelected: (selectedTheme) {
                      configProvider.changeTheme(selectedTheme);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // 7. Action Button: Let's start
              CustomButton(
                text: AppStrings.get('letStart', lang),
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.onboarding,
                  );
                },
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
