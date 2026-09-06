import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/providers/events_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings.dart';
import 'models/event_model.dart';
import 'widgets/event_card.dart';

class CategoryItem {
  final String key;
  final IconData icon;

  const CategoryItem({
    required this.key,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNavIndex = 0;
  String _selectedCategoryKey = 'all';

  final List<CategoryItem> _categories = const [
    CategoryItem(key: 'all', icon: Icons.grid_view_rounded),
    CategoryItem(key: 'sport', icon: Icons.directions_bike_rounded),
    CategoryItem(key: 'birthday', icon: Icons.cake_outlined),
    CategoryItem(key: 'bookClub', icon: Icons.menu_book_rounded),
    CategoryItem(key: 'exhibition', icon: Icons.palette_outlined),
    CategoryItem(key: 'meeting', icon: Icons.groups_rounded),
  ];

  List<EventModel> _getFilteredEvents(List<EventModel> events) {
    if (_selectedCategoryKey == 'all') return events;
    return events
        .where((e) =>
            e.categoryKey.toLowerCase() == _selectedCategoryKey.toLowerCase())
        .toList();
  }

  List<EventModel> _getFavoriteEvents(List<EventModel> events) {
    return events.where((e) => e.isFavorite).toList();
  }

  void _toggleFavorite(EventModel event, String userId) {
    final eventsProvider =
        Provider.of<EventsProvider>(context, listen: false);
    eventsProvider.toggleFavorite(
      userId: userId,
      eventId: event.id,
      isFavorite: !event.isFavorite,
    );
  }

  void _showLanguageDialog(BuildContext context, String currentLang) {
    final isDark =
        Provider.of<AppConfigProvider>(context, listen: false).isDarkMode;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkInputs : AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppStrings.get('language', currentLang),
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.white : AppColors.lightMainText,
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                title: Text(
                  'English',
                  style: GoogleFonts.poppins(
                    fontWeight: currentLang == 'en'
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: currentLang == 'en'
                        ? primaryColor
                        : (isDark ? AppColors.white : AppColors.lightMainText),
                  ),
                ),
                trailing: currentLang == 'en'
                    ? Icon(Icons.check_circle_rounded, color: primaryColor)
                    : null,
                onTap: () {
                  Provider.of<AppConfigProvider>(context, listen: false)
                      .changeLanguage('en');
                  Navigator.pop(ctx);
                },
              ),
              const Divider(),
              ListTile(
                title: Text(
                  'العربية',
                  style: GoogleFonts.poppins(
                    fontWeight: currentLang == 'ar'
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: currentLang == 'ar'
                        ? primaryColor
                        : (isDark ? AppColors.white : AppColors.lightMainText),
                  ),
                ),
                trailing: currentLang == 'ar'
                    ? Icon(Icons.check_circle_rounded, color: primaryColor)
                    : null,
                onTap: () {
                  Provider.of<AppConfigProvider>(context, listen: false)
                      .changeLanguage('ar');
                  Navigator.pop(ctx);
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context, String lang) {
    final isDark =
        Provider.of<AppConfigProvider>(context, listen: false).isDarkMode;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkInputs : AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            AppStrings.get('logout', lang),
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.white : AppColors.lightMainText,
            ),
          ),
          content: Text(
            lang == 'ar'
                ? 'هل أنت متأكد من رغبتك في تسجيل الخروج؟'
                : 'Are you sure you want to logout?',
            style: GoogleFonts.poppins(
              color: isDark ? AppColors.darkSecText : AppColors.lightSecText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                lang == 'ar' ? 'إلغاء' : 'Cancel',
                style: GoogleFonts.poppins(
                  color: isDark ? AppColors.darkSecText : AppColors.lightSecText,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lightRed,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              onPressed: () async {
                Navigator.pop(ctx);
                // تسجيل الخروج الحقيقي من Firebase Auth
                await Provider.of<AuthProvider>(context, listen: false)
                    .logout();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.login,
                    (route) => false,
                  );
                }
              },
              child: Text(
                AppStrings.get('logout', lang),
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _seedEventsForCurrentUser(String userId) async {
    final eventsProvider = Provider.of<EventsProvider>(context, listen: false);
    final dummyEvents = [
      EventModel(id: '', title: 'اجتماع الفريق السنوي', categoryKey: 'meeting', date: '12/10/2026', time: '10:00 AM', description: 'اجتماع دوري لمناقشة خطة العمل وأداء التطبيق وتوزيع المهام.', imageLight: AppAssets.meetingLight, imageDark: AppAssets.meetingDark, isFavorite: true),
      EventModel(id: '', title: 'نادي الكتاب والقراءة', categoryKey: 'bookClub', date: '15/10/2026', time: '04:00 PM', description: 'جلسة نقاشية حول الروايات الأدبية وتطوير الذات.', imageLight: AppAssets.bookClubLight, imageDark: AppAssets.bookClubDark, isFavorite: false),
      EventModel(id: '', title: 'مباراة كرة قدم وتحدي', categoryKey: 'sport', date: '18/10/2026', time: '07:30 PM', description: 'مباراة ودية في الملعب الرياضي مع الأصدقاء.', imageLight: AppAssets.sportLight, imageDark: AppAssets.sportDark, isFavorite: true),
      EventModel(id: '', title: 'معرض الفنون الحديثة', categoryKey: 'exhibition', date: '20/10/2026', time: '05:00 PM', description: 'زيارة المعرض الفني السنوي لمشاهدة اللوحات والأعمال الفنية المعاصرة.', imageLight: AppAssets.exhibitionLight, imageDark: AppAssets.exhibitionDark, isFavorite: false),
      EventModel(id: '', title: 'حفلة عيد ميلاد', categoryKey: 'birthday', date: '25/10/2026', time: '08:00 PM', description: 'الاحتفال بعيد ميلاد وتقديم الهدايا وقضاء وقت ممتع.', imageLight: AppAssets.birthdayLight, imageDark: AppAssets.birthdayDark, isFavorite: true),
    ];

    for (var ev in dummyEvents) {
      await eventsProvider.addEvent(userId: userId, event: ev);
    }
  }

  bool _dataInjected = false;

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    
    // حقن البيانات تلقائياً للمستخدم إذا كان حسابه جديداً / فارغاً
    if (!_dataInjected && authProvider.firebaseUser?.uid != null) {
      _dataInjected = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final userId = authProvider.firebaseUser!.uid;
        try {
          final snapshot = await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .collection('events')
              .limit(1)
              .get();
          if (snapshot.docs.isEmpty) {
            await _seedEventsForCurrentUser(userId);
          }
        } catch (_) {}
      });
    }

    final isDark = configProvider.isDarkMode;
    final lang = configProvider.locale.languageCode;
    final userId = authProvider.firebaseUser?.uid ?? '';
    final userName = authProvider.userModel?.name ?? 'مرحباً';
    final userEmail = authProvider.userModel?.email ?? '';

    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final navBg = isDark ? AppColors.darkInputs : AppColors.white;
    final unselectedNavColor =
        isDark ? AppColors.darkSecText : AppColors.lightSecText;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addEvent);
        },
        backgroundColor: primaryColor,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add_rounded,
          color: AppColors.white,
          size: 28,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: navBg,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  index: 0,
                  icon: Icons.home_rounded,
                  label: AppStrings.get('home', lang),
                  isSelected: _selectedNavIndex == 0,
                  primaryColor: primaryColor,
                  unselectedColor: unselectedNavColor,
                ),
                _buildNavItem(
                  index: 1,
                  icon: _selectedNavIndex == 1
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  label: AppStrings.get('favorite', lang),
                  isSelected: _selectedNavIndex == 1,
                  primaryColor: primaryColor,
                  unselectedColor: unselectedNavColor,
                ),
                _buildNavItem(
                  index: 2,
                  icon: _selectedNavIndex == 2
                      ? Icons.person_rounded
                      : Icons.person_outline_rounded,
                  label: AppStrings.get('profile', lang),
                  isSelected: _selectedNavIndex == 2,
                  primaryColor: primaryColor,
                  unselectedColor: unselectedNavColor,
                ),
              ],
            ),
          ),
        ),
      ),
      // StreamBuilder يستمع لأيفنتات اليوزر من Firestore بشكل real-time
      body: SafeArea(
        child: userId.isEmpty
            ? const SizedBox()
            : StreamBuilder<List<EventModel>>(
                stream: Provider.of<EventsProvider>(context, listen: false)
                    .getEventsStream(userId),
                builder: (context, snapshot) {
                  final events = snapshot.data ?? [];
                  return _selectedNavIndex == 0
                      ? _buildHomeTab(
                          context, isDark, lang, primaryColor,
                          userName, userId, events)
                      : _selectedNavIndex == 1
                          ? _buildFavoriteTab(
                              context, isDark, lang, primaryColor,
                              userId, events)
                          : _buildProfileTab(
                              context, isDark, lang, primaryColor,
                              userName, userEmail);
                },
              ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
    required Color primaryColor,
    required Color unselectedColor,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? primaryColor : unselectedColor,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? primaryColor : unselectedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab(
    BuildContext context,
    bool isDark,
    String lang,
    Color primaryColor,
    String userName,
    String userId,
    List<EventModel> events,
  ) {
    final titleColor =
        isDark ? AppColors.white : AppColors.lightMainText;
    final subtitleColor =
        isDark ? AppColors.darkSecText : AppColors.lightSecText;
    final eventsToShow = _getFilteredEvents(events);

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // 1. Header with User Greeting & Toggle Controls
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.get('welcomeBack', lang),
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: subtitleColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      userName,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Provider.of<AppConfigProvider>(context, listen: false)
                            .toggleTheme();
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          isDark
                              ? Icons.nightlight_round
                              : Icons.wb_sunny_outlined,
                          color: primaryColor,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    InkWell(
                      onTap: () {
                        Provider.of<AppConfigProvider>(context, listen: false)
                            .toggleLanguage();
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          lang.toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // 2. Horizontal Category Filter Tabs
        SliverToBoxAdapter(
          child: SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategoryKey == category.key;

                final tabBg = isSelected
                    ? primaryColor
                    : (isDark ? AppColors.darkInputs : AppColors.white);
                final tabBorder = isSelected
                    ? primaryColor
                    : (isDark
                        ? AppColors.darkStroke
                        : const Color(0xFFE5E9F2));
                final tabContentColor = isSelected
                    ? AppColors.white
                    : (isDark
                        ? AppColors.darkSecText
                        : AppColors.lightMainText);

                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedCategoryKey = category.key;
                    });
                  },
                  borderRadius: BorderRadius.circular(22),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: tabBg,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: tabBorder, width: 1.5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category.icon,
                          size: 18,
                          color: tabContentColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppStrings.get(category.key, lang),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: tabContentColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),

        // 3. Event Cards List
        if (eventsToShow.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      lang == 'ar' ? 'لا توجد فعاليات' : 'No events found',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: subtitleColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      ),
                      onPressed: () => _seedEventsForCurrentUser(userId),
                      icon: const Icon(Icons.add_circle_outline, size: 20),
                      label: Text(
                        lang == 'ar' ? 'إضافة فعاليات تجريبية' : 'Add Sample Events',
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final event = eventsToShow[index];
                  return EventCard(
                    event: event,
                    onFavoriteToggle: () => _toggleFavorite(event, userId),
                    onTap: () async {
                      await Navigator.pushNamed(
                        context,
                        AppRoutes.eventDetails,
                        arguments: event,
                      );
                      // Firestore Stream يحدث الـ UI تلقائياً — لا حاجة لـ setState
                    },
                  );
                },
                childCount: eventsToShow.length,
              ),
            ),
          ),

        const SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  Widget _buildFavoriteTab(
    BuildContext context,
    bool isDark,
    String lang,
    Color primaryColor,
    String userId,
    List<EventModel> events,
  ) {
    final favorites = _getFavoriteEvents(events);
    final titleColor = isDark ? AppColors.white : AppColors.lightMainText;
    final subtitleColor =
        isDark ? AppColors.darkSecText : AppColors.lightSecText;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text(
              AppStrings.get('favorite', lang),
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
          ),
        ),
        if (favorites.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Center(
                child: Text(
                  lang == 'ar'
                      ? 'لا توجد فعاليات مفضلة بعد'
                      : 'No favorite events yet',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: subtitleColor,
                  ),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final event = favorites[index];
                  return EventCard(
                    event: event,
                    onFavoriteToggle: () => _toggleFavorite(event, userId),
                    onTap: () async {
                      await Navigator.pushNamed(
                        context,
                        AppRoutes.eventDetails,
                        arguments: event,
                      );
                    },
                  );
                },
                childCount: favorites.length,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProfileTab(
    BuildContext context,
    bool isDark,
    String lang,
    Color primaryColor,
    String userName,
    String userEmail,
  ) {
    final titleColor = isDark ? AppColors.white : AppColors.lightMainText;
    final subtitleColor =
        isDark ? AppColors.darkSecText : AppColors.lightSecText;
    final itemBg = isDark ? AppColors.darkInputs : AppColors.white;
    final itemBorder = isDark ? AppColors.darkStroke : const Color(0xFFF0F0F0);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),

          // 1. Profile Avatar
          Center(
            child: Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                AppAssets.profilePic,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: primaryColor,
                    child: Center(
                      child: Text(
                        userName.isNotEmpty
                            ? userName[0].toUpperCase()
                            : 'U',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 2. User Name from Firebase
          Text(
            userName,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: titleColor,
            ),
          ),

          const SizedBox(height: 4),

          // 3. User Email from Firebase
          Text(
            userEmail,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: subtitleColor,
            ),
          ),

          const SizedBox(height: 32),

          // 4. Dark mode Toggle Row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: itemBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: itemBorder, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.get('darkMode', lang),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                Switch(
                  value: isDark,
                  activeThumbColor: AppColors.white,
                  activeTrackColor: primaryColor,
                  inactiveThumbColor: AppColors.white,
                  inactiveTrackColor:
                      isDark ? AppColors.darkStroke : AppColors.lightDisable,
                  onChanged: (value) {
                    Provider.of<AppConfigProvider>(context, listen: false)
                        .changeTheme(value ? ThemeMode.dark : ThemeMode.light);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 5. Language Row
          InkWell(
            onTap: () {
              _showLanguageDialog(context, lang);
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                color: itemBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: itemBorder, width: 1.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.get('language', lang),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: primaryColor,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 6. Logout Row
          InkWell(
            onTap: () {
              _showLogoutDialog(context, lang);
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                color: itemBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: itemBorder, width: 1.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.get('logout', lang),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),
                  const Icon(
                    Icons.logout_rounded,
                    size: 22,
                    color: AppColors.lightRed,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 60),
        ],
      ),
    );
  }
}
