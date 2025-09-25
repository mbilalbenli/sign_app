import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/haptic_utils.dart';
import 'package:sign_app/presentation/widgets/atoms/custom_slider.dart';

class FontSizeControl extends StatelessWidget {
  const FontSizeControl({
    required this.fontSize,
    required this.isFitToScreen,
    required this.onFontSizeChanged,
    required this.onFitToScreenChanged,
    super.key,
  });

  final double fontSize;
  final bool isFitToScreen;
  final ValueChanged<double> onFontSizeChanged;
  final ValueChanged<bool> onFitToScreenChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(AppConstants.paddingMedium.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium.r),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Font Size',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Fit to Screen',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Switch(
                    value: isFitToScreen,
                    onChanged: (value) {
                      HapticUtils.selectionClick();
                      onFitToScreenChanged(value);
                    },
                    activeThumbColor: theme.colorScheme.primary,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 16.h),
          AnimatedOpacity(
            opacity: isFitToScreen ? 0.5 : 1.0,
            duration: AppConstants.animationFast,
            child: IgnorePointer(
              ignoring: isFitToScreen,
              child: Column(
                children: [
                  CustomSlider(
                    value: fontSize,
                    onChanged: onFontSizeChanged,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _QuickSizeButton(
                        label: 'S',
                        size: 18,
                        currentSize: fontSize,
                        onTap: () {
                          HapticUtils.lightImpact();
                          onFontSizeChanged(18);
                        },
                      ),
                      _QuickSizeButton(
                        label: 'M',
                        size: 24,
                        currentSize: fontSize,
                        onTap: () {
                          HapticUtils.lightImpact();
                          onFontSizeChanged(24);
                        },
                      ),
                      _QuickSizeButton(
                        label: 'L',
                        size: 36,
                        currentSize: fontSize,
                        onTap: () {
                          HapticUtils.lightImpact();
                          onFontSizeChanged(36);
                        },
                      ),
                      _QuickSizeButton(
                        label: 'XL',
                        size: 48,
                        currentSize: fontSize,
                        onTap: () {
                          HapticUtils.lightImpact();
                          onFontSizeChanged(48);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isFitToScreen) ...[
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 8.h,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16.sp,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Font size will automatically adjust to fit the screen',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuickSizeButton extends StatelessWidget {
  const _QuickSizeButton({
    required this.label,
    required this.size,
    required this.currentSize,
    required this.onTap,
  });

  final String label;
  final double size;
  final double currentSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSelected = (currentSize - size).abs() < 2;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 8.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
