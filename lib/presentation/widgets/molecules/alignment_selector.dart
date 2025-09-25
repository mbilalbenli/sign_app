import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/haptic_utils.dart';

class AlignmentSelector extends StatelessWidget {
  const AlignmentSelector({
    required this.selectedAlignment,
    required this.onAlignmentChanged,
    super.key,
  });

  final TextAlign selectedAlignment;
  final ValueChanged<TextAlign> onAlignmentChanged;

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
          Text(
            'Text Alignment',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _AlignmentButton(
                icon: Icons.format_align_left,
                alignment: TextAlign.left,
                selectedAlignment: selectedAlignment,
                onTap: () {
                  HapticUtils.alignmentChangeFeedback();
                  onAlignmentChanged(TextAlign.left);
                },
                tooltip: 'Left',
              ),
              _AlignmentButton(
                icon: Icons.format_align_center,
                alignment: TextAlign.center,
                selectedAlignment: selectedAlignment,
                onTap: () {
                  HapticUtils.alignmentChangeFeedback();
                  onAlignmentChanged(TextAlign.center);
                },
                tooltip: 'Center',
              ),
              _AlignmentButton(
                icon: Icons.format_align_right,
                alignment: TextAlign.right,
                selectedAlignment: selectedAlignment,
                onTap: () {
                  HapticUtils.alignmentChangeFeedback();
                  onAlignmentChanged(TextAlign.right);
                },
                tooltip: 'Right',
              ),
              _AlignmentButton(
                icon: Icons.format_align_justify,
                alignment: TextAlign.justify,
                selectedAlignment: selectedAlignment,
                onTap: () {
                  HapticUtils.alignmentChangeFeedback();
                  onAlignmentChanged(TextAlign.justify);
                },
                tooltip: 'Justify',
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
            ),
            child: Row(
              children: [
                Icon(
                  _getAlignmentIcon(selectedAlignment),
                  size: 16.sp,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                SizedBox(width: 8.w),
                Text(
                  _getAlignmentText(selectedAlignment),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getAlignmentIcon(TextAlign alignment) {
    switch (alignment) {
      case TextAlign.left:
        return Icons.format_align_left;
      case TextAlign.center:
        return Icons.format_align_center;
      case TextAlign.right:
        return Icons.format_align_right;
      case TextAlign.justify:
        return Icons.format_align_justify;
      case TextAlign.start:
        return Icons.format_align_left;
      case TextAlign.end:
        return Icons.format_align_right;
    }
  }

  String _getAlignmentText(TextAlign alignment) {
    switch (alignment) {
      case TextAlign.left:
        return 'Aligned to Left';
      case TextAlign.center:
        return 'Centered';
      case TextAlign.right:
        return 'Aligned to Right';
      case TextAlign.justify:
        return 'Justified';
      case TextAlign.start:
        return 'Start';
      case TextAlign.end:
        return 'End';
    }
  }
}

class _AlignmentButton extends StatelessWidget {
  const _AlignmentButton({
    required this.icon,
    required this.alignment,
    required this.selectedAlignment,
    required this.onTap,
    required this.tooltip,
  });

  final IconData icon;
  final TextAlign alignment;
  final TextAlign selectedAlignment;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSelected = alignment == selectedAlignment;

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
        child: AnimatedContainer(
          duration: AppConstants.animationFast,
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color:
                          theme.colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 8.r,
                      offset: Offset(0, 2.h),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            size: 24.sp,
            color: isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
