import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/app_colors.dart';
import '../models/event_model.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onTap;

  const EventCard({
    super.key,
    required this.event,
    this.onFavoriteToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg =
        isDark ? AppColors.darkInputs : AppColors.lightInputs;
    final borderColor =
        isDark ? AppColors.darkStroke : const Color(0xFFE5E9F2);
    final titleColor =
        isDark ? AppColors.white : AppColors.lightMainText;
    final dateBg =
        isDark ? AppColors.darkInputs.withValues(alpha: 0.9) : AppColors.lightBackground.withValues(alpha: 0.95);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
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
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Event Image with Date Badge overlay
              Stack(
                children: [
                  // Image
                  SizedBox(
                    height: 155,
                    width: double.infinity,
                    child: Image.asset(
                      isDark ? event.imageDark : event.imageLight,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: isDark
                              ? AppColors.darkBackground
                              : AppColors.lightBackground,
                          child: Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              color: primaryColor,
                              size: 40,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Date Badge on top-left
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: dateBg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: primaryColor,
                          width: 1.2,
                        ),
                      ),
                      child: Text(
                        event.date,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // 2. Bottom Bar with Title & Favorite Heart
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        event.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: titleColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: onFavoriteToggle,
                      borderRadius: BorderRadius.circular(20),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                          event.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border_rounded,
                          color: primaryColor,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
