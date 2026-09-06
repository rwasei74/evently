import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_config_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/providers/events_provider.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings.dart';
import '../home/models/event_model.dart';

class EventDetailsScreen extends StatefulWidget {
  final EventModel event;

  const EventDetailsScreen({
    super.key,
    required this.event,
  });

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late EventModel _currentEvent;

  @override
  void initState() {
    super.initState();
    _currentEvent = widget.event;
  }

  void _onEdit() async {
    final updated = await Navigator.pushNamed(
      context,
      AppRoutes.editEvent,
      arguments: _currentEvent,
    );
    if (updated is EventModel) {
      setState(() {
        _currentEvent = updated;
      });
    }
  }

  void _onDelete(String lang) {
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
            AppStrings.get('deleteEvent', lang),
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.white : AppColors.lightMainText,
            ),
          ),
          content: Text(
            AppStrings.get('deleteConfirm', lang),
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
                Navigator.pop(ctx); // Close dialog
                
                final userId = Provider.of<AuthProvider>(context, listen: false).firebaseUser?.uid;
                if (userId != null) {
                  final eventsProvider = Provider.of<EventsProvider>(context, listen: false);
                  final success = await eventsProvider.deleteEvent(userId: userId, eventId: _currentEvent.id);
                  
                  if (mounted) {
                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(lang == 'ar' ? 'تم حذف الفعالية بنجاح' : 'Event deleted successfully'),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context); // Close details screen
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(eventsProvider.errorMessage ?? 'حدث خطأ'),
                          backgroundColor: AppColors.lightRed,
                        ),
                      );
                    }
                  }
                }
              },
              child: Text(
                AppStrings.get('delete', lang),
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);
    final isDark = configProvider.isDarkMode;
    final lang = configProvider.locale.languageCode;

    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final titleColor =
        isDark ? AppColors.white : AppColors.lightMainText;
    final subtitleColor =
        isDark ? AppColors.darkSecText : AppColors.lightSecText;
    final cardBg =
        isDark ? AppColors.darkInputs : AppColors.white;
    final cardBorder =
        isDark ? AppColors.darkStroke : const Color(0xFFE5E9F2);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Bar: Back Button | Centered Title | Edit & Delete Buttons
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

                  // Title in Center
                  Text(
                    AppStrings.get('eventDetails', lang),
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: titleColor,
                    ),
                  ),

                  // Edit & Delete Actions
                  Row(
                    children: [
                      // Edit Button
                      InkWell(
                        onTap: _onEdit,
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            Icons.mode_edit_outline_outlined,
                            size: 22,
                            color: primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),

                      // Delete Button
                      InkWell(
                        onTap: () => _onDelete(lang),
                        borderRadius: BorderRadius.circular(8),
                        child: const Padding(
                          padding: EdgeInsets.all(6),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            size: 22,
                            color: AppColors.lightRed,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // 2. Category Image Card
              Container(
                height: 200,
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
                  isDark ? _currentEvent.imageDark : _currentEvent.imageLight,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // 3. Event Title
              Text(
                _currentEvent.title,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                ),
              ),

              const SizedBox(height: 16),

              // 4. Date & Time Info Card
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorder, width: 1.5),
                ),
                child: Row(
                  children: [
                    // Icon Box
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: primaryColor.withValues(alpha: 0.3),
                          width: 1.2,
                        ),
                      ),
                      child: Icon(
                        Icons.calendar_month_outlined,
                        color: primaryColor,
                        size: 24,
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Date & Time Column
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _currentEvent.date,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _currentEvent.time,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 5. Description Header
              Text(
                AppStrings.get('description', lang),
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: titleColor,
                ),
              ),

              const SizedBox(height: 10),

              // 6. Description Text Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorder, width: 1.5),
                ),
                child: Text(
                  _currentEvent.description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.55,
                    color: subtitleColor,
                  ),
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
