import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/haptic_utils.dart';

class ColorPickerButton extends StatelessWidget {
  const ColorPickerButton({
    required this.selectedColor,
    required this.onColorSelected,
    this.colors = AppConstants.textColors,
    this.label,
    super.key,
  });

  final Color selectedColor;
  final List<Color> colors;
  final ValueChanged<Color> onColorSelected;
  final String? label;

  void _showColorPicker(BuildContext context) {
    HapticUtils.lightImpact();

    showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.borderRadiusLarge.r),
        ),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(AppConstants.paddingMedium.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (label != null) ...[
                Text(
                  label!,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 16.h),
              ],
              Wrap(
                spacing: 12.w,
                runSpacing: 12.h,
                children: colors.map((color) {
                  final isSelected =
                      color.toARGB32() == selectedColor.toARGB32();
                  return GestureDetector(
                    onTap: () {
                      HapticUtils.colorSelectionFeedback();
                      onColorSelected(color);
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey.withValues(alpha: 0.3),
                          width: isSelected ? 3.w : 1.w,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4.r,
                            offset: Offset(0, 2.h),
                          ),
                        ],
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.check,
                              color: color.computeLuminance() > 0.5
                                  ? Colors.black
                                  : Colors.white,
                              size: 20.sp,
                            )
                          : null,
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 8.h),
        ],
        InkWell(
          onTap: () => _showColorPicker(context),
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium.r),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.colorScheme.outline,
                width: 1.w,
              ),
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                        color: selectedColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color:
                              theme.colorScheme.outline.withValues(alpha: 0.5),
                          width: 1.w,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      '#${selectedColor.toARGB32().toRadixString(16).substring(2).toUpperCase()}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  size: 24.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
