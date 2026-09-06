import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/providers/events_provider.dart';
import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../home/models/event_model.dart';
import 'add_event_screen.dart';

class EditEventScreen extends StatefulWidget {
  final EventModel? event;

  const EditEventScreen({
    super.key,
    this.event,
  });

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;

  late int _selectedCategoryIndex;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _dateString;
  String? _timeString;
  EventModel? _targetEvent;

  final List<EventCategoryData> _categories = const [
    EventCategoryData(
      key: 'bookClub',
      icon: Icons.menu_book_rounded,
      imageLight: AppAssets.bookClubLight,
      imageDark: AppAssets.bookClubDark,
    ),
    EventCategoryData(
      key: 'sport',
      icon: Icons.directions_bike_rounded,
      imageLight: AppAssets.sportLight,
      imageDark: AppAssets.sportDark,
    ),
    EventCategoryData(
      key: 'birthday',
      icon: Icons.cake_outlined,
      imageLight: AppAssets.birthdayLight,
      imageDark: AppAssets.birthdayDark,
    ),
    EventCategoryData(
      key: 'exhibition',
      icon: Icons.palette_outlined,
      imageLight: AppAssets.exhibitionLight,
      imageDark: AppAssets.exhibitionDark,
    ),
    EventCategoryData(
      key: 'meeting',
      icon: Icons.groups_rounded,
      imageLight: AppAssets.meetingLight,
      imageDark: AppAssets.meetingDark,
    ),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_targetEvent == null) {
      final args = ModalRoute.of(context)?.settings.arguments;
      _targetEvent = widget.event ?? (args is EventModel ? args : null);

      final initialTitle = _targetEvent?.title ?? '';
      final initialDesc = _targetEvent?.description ?? '';

      _titleController = TextEditingController(text: initialTitle);
      _descriptionController = TextEditingController(text: initialDesc);
      _dateString = _targetEvent?.date;
      _timeString = _targetEvent?.time;

      final catKey = _targetEvent?.categoryKey.toLowerCase() ?? 'bookclub';
      final foundIdx = _categories.indexWhere(
        (c) => c.key.toLowerCase() == catKey,
      );
      _selectedCategoryIndex = foundIdx != -1 ? foundIdx : 0;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateString = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  Future<void> _pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _timeString = picked.format(context);
      });
    }
  }

  Future<void> _onUpdateEvent(String lang) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final userId =
        Provider.of<AuthProvider>(context, listen: false).firebaseUser?.uid;
    if (userId == null || _targetEvent == null) return;

    final selectedCategory = _categories[_selectedCategoryIndex];
    final updated = _targetEvent!.copyWith(
      title: _titleController.text.trim(),
      categoryKey: selectedCategory.key,
      date: _dateString ?? _targetEvent!.date,
      time: _timeString ?? _targetEvent!.time,
      description: _descriptionController.text.trim(),
      imageLight: selectedCategory.imageLight,
      imageDark: selectedCategory.imageDark,
    );

    final eventsProvider =
        Provider.of<EventsProvider>(context, listen: false);
    final success = await eventsProvider.updateEvent(
      userId: userId,
      event: updated,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            lang == 'ar'
                ? 'تم تحديث الفعالية بنجاح'
                : 'Event updated successfully',
          ),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context, updated);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(eventsProvider.errorMessage ?? 'حدث خطأ'),
          backgroundColor: AppColors.lightRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);
    final eventsProvider = Provider.of<EventsProvider>(context);
    final isDark = configProvider.isDarkMode;
    final lang = configProvider.locale.languageCode;

    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final titleColor =
        isDark ? AppColors.white : AppColors.lightMainText;
    final cardBg =
        isDark ? AppColors.darkInputs : AppColors.white;
    final cardBorder =
        isDark ? AppColors.darkStroke : const Color(0xFFE5E9F2);
    final selectedCategory = _categories[_selectedCategoryIndex];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Top Bar: Back Button | Centered Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
                    Text(
                      AppStrings.get('editEvent', lang),
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(width: 38, height: 38),
                  ],
                ),

                const SizedBox(height: 16),

                // 2. Selected Category Image Display Card
                Container(
                  height: 195,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: cardBorder, width: 1.5),
                    boxShadow: isDark
                        ? []
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    isDark
                        ? selectedCategory.imageDark
                        : selectedCategory.imageLight,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 16),

                // 3. Category Tabs
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _categories.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      final isSelected = _selectedCategoryIndex == index;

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
                            _selectedCategoryIndex = index;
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
                                cat.icon,
                                size: 18,
                                color: tabContentColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                AppStrings.get(cat.key, lang),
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

                const SizedBox(height: 20),

                // 4. Title Field
                Text(
                  AppStrings.get('title', lang),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  controller: _titleController,
                  hintText: AppStrings.get('eventTitle', lang),
                  textInputAction: TextInputAction.next,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return AppStrings.get('eventTitle', lang);
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // 5. Description Field
                Text(
                  AppStrings.get('description', lang),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  controller: _descriptionController,
                  hintText: AppStrings.get('eventDescription', lang),
                  maxLines: 5,
                  textInputAction: TextInputAction.done,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return AppStrings.get('eventDescription', lang);
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // 6. Event Date Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 20,
                          color: titleColor,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          AppStrings.get('eventDate', lang),
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: titleColor,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () => _pickDate(context),
                      borderRadius: BorderRadius.circular(6),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Text(
                          _dateString ?? AppStrings.get('chooseDate', lang),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // 7. Event Time Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 20,
                          color: titleColor,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          AppStrings.get('eventTime', lang),
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: titleColor,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () => _pickTime(context),
                      borderRadius: BorderRadius.circular(6),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Text(
                          _timeString ?? AppStrings.get('chooseTime', lang),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // 8. Update Event Button
                CustomButton(
                  text: AppStrings.get('updateEvent', lang),
                  onPressed: () => _onUpdateEvent(lang),
                  isLoading: eventsProvider.isLoading,
                  height: 54,
                  borderRadius: 16,
                  backgroundColor: primaryColor,
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
