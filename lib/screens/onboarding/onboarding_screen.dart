import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings.dart';
import '../../core/utils/app_text_styles.dart';

class OnboardingItem {
  final String imageLight;
  final String imageDark;
  final String titleKey;
  final String descKey;

  const OnboardingItem({
    required this.imageLight,
    required this.imageDark,
    required this.titleKey,
    required this.descKey,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _pages = const [
    OnboardingItem(
      imageLight: AppAssets.onboarding1Light,
      imageDark: AppAssets.onboarding1Dark,
      titleKey: 'onboardingTitle1',
      descKey: 'onboardingDesc1',
    ),
    OnboardingItem(
      imageLight: AppAssets.onboarding2Light,
      imageDark: AppAssets.onboarding2Dark,
      titleKey: 'onboardingTitle2',
      descKey: 'onboardingDesc2',
    ),
    OnboardingItem(
      imageLight: AppAssets.onboarding3Light,
      imageDark: AppAssets.onboarding3Dark,
      titleKey: 'onboardingTitle3',
      descKey: 'onboardingDesc3',
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipToEnd() {
    _pageController.animateToPage(
      _pages.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              // 1. Top Bar: Back Button | Centered Logo | Skip Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button (shown on page 2 & 3)
                  if (_currentPage > 0)
                    InkWell(
                      onTap: _previousPage,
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
                    )
                  else
                    const SizedBox(width: 38, height: 38),

                  // Logo in center
                  Image.asset(
                    AppAssets.logo,
                    height: 26,
                    fit: BoxFit.contain,
                  ),

                  // Skip Button (shown on page 1 & 2)
                  if (_currentPage < _pages.length - 1)
                    InkWell(
                      onTap: _skipToEnd,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: primaryColor, width: 1.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          AppStrings.get('skip', lang),
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 38, height: 38),
                ],
              ),

              const SizedBox(height: 8),

              // 2. PageView Content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = _pages[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Spacer(),

                        // Illustration Image
                        Center(
                          child: Image.asset(
                            isDark ? item.imageDark : item.imageLight,
                            height: MediaQuery.of(context).size.height * 0.36,
                            fit: BoxFit.contain,
                          ),
                        ),

                        const Spacer(),

                        // Page Indicator (Dots) below image
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              _pages.length,
                              (dotIndex) => AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 3),
                                height: 6,
                                width: _currentPage == dotIndex ? 22 : 6,
                                decoration: BoxDecoration(
                                  color: _currentPage == dotIndex
                                      ? primaryColor
                                      : (isDark
                                          ? AppColors.white.withValues(alpha: 0.6)
                                          : AppColors.lightDisable),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Title
                        Text(
                          AppStrings.get(item.titleKey, lang),
                          style: AppTextStyles.heading20Bold(
                            color: isDark
                                ? AppColors.white
                                : AppColors.lightMainText,
                          ),
                          textAlign: TextAlign.start,
                        ),

                        const SizedBox(height: 12),

                        // Description
                        Text(
                          AppStrings.get(item.descKey, lang),
                          style: AppTextStyles.body14Regular(
                            color: isDark
                                ? AppColors.darkSecText
                                : AppColors.lightSecText,
                          ).copyWith(
                            height: 1.45,
                          ),
                          textAlign: TextAlign.start,
                        ),

                        const SizedBox(height: 16),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // 3. Bottom Full-Width Action Button ("Next" or "Get started")
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    _currentPage == _pages.length - 1
                        ? AppStrings.get('getStarted', lang)
                        : AppStrings.get('next', lang),
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
