import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/haptic_utils.dart';

class CustomSlider extends StatelessWidget {
  const CustomSlider({
    required this.value,
    required this.onChanged,
    this.min = AppConstants.minFontSize,
    this.max = AppConstants.maxManualFontSize,
    this.label,
    this.divisions,
    super.key,
  });

  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  final String? label;
  final int? divisions;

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
        Row(
          children: [
            Text(
              min.toStringAsFixed(0),
              style: TextStyle(
                fontSize: 12.sp,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: theme.colorScheme.primary,
                  inactiveTrackColor:
                      theme.colorScheme.primary.withValues(alpha: 0.3),
                  thumbColor: theme.colorScheme.primary,
                  overlayColor:
                      theme.colorScheme.primary.withValues(alpha: 0.2),
                  thumbShape: RoundSliderThumbShape(
                    enabledThumbRadius: 8.r,
                  ),
                  overlayShape: RoundSliderOverlayShape(
                    overlayRadius: 16.r,
                  ),
                  trackHeight: 4.h,
                  valueIndicatorColor: theme.colorScheme.primary,
                  valueIndicatorTextStyle: TextStyle(
                    color: theme.colorScheme.onPrimary,
                    fontSize: 12.sp,
                  ),
                ),
                child: Slider(
                  value: value.clamp(min, max),
                  min: min,
                  max: max,
                  divisions: divisions ?? AppConstants.sliderDivisions,
                  label: value.toStringAsFixed(0),
                  onChanged: (newValue) {
                    HapticUtils.sliderFeedback();
                    onChanged(newValue);
                  },
                ),
              ),
            ),
            Text(
              max.toStringAsFixed(0),
              style: TextStyle(
                fontSize: 12.sp,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
        Center(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 4.h,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
            ),
            child: Text(
              value.toStringAsFixed(0),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
