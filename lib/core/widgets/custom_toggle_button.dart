import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

class CustomToggleItem<T> {
  final T value;
  final String? label;
  final IconData? icon;

  const CustomToggleItem({
    required this.value,
    this.label,
    this.icon,
  });
}

class CustomToggleButton<T> extends StatelessWidget {
  final List<CustomToggleItem<T>> items;
  final T selectedValue;
  final ValueChanged<T> onSelected;
  final double? itemWidth;
  final double? itemHeight;

  const CustomToggleButton({
    super.key,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.itemWidth,
    this.itemHeight,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final unselectedBg =
        isDark ? AppColors.darkInputs : AppColors.lightInputs;
    final borderColor =
        isDark ? AppColors.darkStroke : primaryColor;

    return Container(
      decoration: BoxDecoration(
        color: unselectedBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: items.map((item) {
          final isSelected = item.value == selectedValue;
          return GestureDetector(
            onTap: () => onSelected(item.value),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              width: itemWidth,
              height: itemHeight,
              padding: itemWidth != null
                  ? const EdgeInsets.symmetric(vertical: 8)
                  : const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: item.icon != null
                    ? Icon(
                        item.icon,
                        size: 20,
                        color: isSelected
                            ? AppColors.white
                            : primaryColor,
                      )
                    : Text(
                        item.label ?? '',
                        style: AppTextStyles.label14Medium(
                          color: isSelected
                              ? AppColors.white
                              : primaryColor,
                        ).copyWith(
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
