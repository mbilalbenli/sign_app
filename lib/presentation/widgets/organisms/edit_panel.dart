import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/logger.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/presentation/widgets/atoms/color_picker_button.dart';
import 'package:sign_app/presentation/widgets/atoms/custom_text_field.dart';
import 'package:sign_app/presentation/widgets/molecules/alignment_selector.dart';
import 'package:sign_app/presentation/widgets/molecules/font_size_control.dart';

class EditPanel extends StatelessWidget {
  const EditPanel({
    required this.message,
    required this.onMessageChanged,
    required this.onSwitchToDisplay,
    super.key,
  });

  final Message message;
  final ValueChanged<Message> onMessageChanged;
  final VoidCallback onSwitchToDisplay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              onSwitchToDisplay: onSwitchToDisplay,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppConstants.paddingMedium.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      initialText: message.text,
                      hintText: AppConstants.defaultHintText,
                      onChanged: (text) {
                        AppLogger.debug('Text field changed: ${text.length} characters', tag: 'EDIT_PANEL');
                        onMessageChanged(message.copyWith(text: text));
                      },
                    ),
                    SizedBox(height: 20.h),
                    FontSizeControl(
                      fontSize: message.fontSize,
                      isFitToScreen: message.isFitToScreen,
                      onFontSizeChanged: (size) {
                        AppLogger.action('Font size changed: $size', tag: 'EDIT_PANEL');
                        onMessageChanged(message.copyWith(fontSize: size));
                      },
                      onFitToScreenChanged: (fit) {
                        AppLogger.action('Fit to screen: $fit', tag: 'EDIT_PANEL');
                        onMessageChanged(message.copyWith(isFitToScreen: fit));
                      },
                    ),
                    SizedBox(height: 20.h),
                    AlignmentSelector(
                      selectedAlignment: message.alignment,
                      onAlignmentChanged: (alignment) {
                        AppLogger.action('Alignment changed: $alignment', tag: 'EDIT_PANEL');
                        onMessageChanged(message.copyWith(alignment: alignment));
                      },
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Expanded(
                          child: ColorPickerButton(
                            label: 'Text Color',
                            selectedColor: message.foregroundColor,
                            onColorSelected: (color) {
                              AppLogger.action('Text color changed: #${color.toARGB32().toRadixString(16).toUpperCase()}', tag: 'EDIT_PANEL');
                              onMessageChanged(message.copyWith(foregroundColor: color));
                            },
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: ColorPickerButton(
                            label: 'Background',
                            selectedColor: message.backgroundColor,
                            colors: AppConstants.backgroundColors,
                            onColorSelected: (color) {
                              AppLogger.action('Background color changed: #${color.toARGB32().toRadixString(16).toUpperCase()}', tag: 'EDIT_PANEL');
                              onMessageChanged(message.copyWith(backgroundColor: color));
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    _PreviewSection(message: message),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.onSwitchToDisplay,
  });

  final VoidCallback onSwitchToDisplay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium.w,
        vertical: AppConstants.paddingSmall.h,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Edit Mode',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          FilledButton.icon(
            onPressed: () {
              AppLogger.action('Display button pressed in edit panel', tag: 'EDIT_PANEL');
              onSwitchToDisplay();
            },
            icon: Icon(Icons.fullscreen, size: 20.sp),
            label: Text(
              'Display',
              style: TextStyle(fontSize: 14.sp),
            ),
            style: FilledButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 8.h,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewSection extends StatelessWidget {
  const _PreviewSection({
    required this.message,
  });

  final Message message;

  Alignment _getAlignment(TextAlign textAlign) {
    switch (textAlign) {
      case TextAlign.left:
      case TextAlign.start:
        return Alignment.centerLeft;
      case TextAlign.right:
      case TextAlign.end:
        return Alignment.centerRight;
      case TextAlign.center:
        return Alignment.center;
      case TextAlign.justify:
        return Alignment.centerLeft; // Justify needs full width, so align left
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              color:
                  theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppConstants.borderRadiusMedium.r - 1),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.preview,
                  size: 16.sp,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Preview',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 200.h,
            width: double.infinity,
            padding: EdgeInsets.all(AppConstants.paddingMedium.w),
            decoration: BoxDecoration(
              color: message.backgroundColor,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(AppConstants.borderRadiusMedium.r - 1),
              ),
            ),
            child: Align(
              alignment: _getAlignment(message.alignment),
              child: Text(
                message.text.isEmpty
                    ? 'Your message will appear here'
                    : message.text,
                style: TextStyle(
                  fontSize: message.isFitToScreen ? 24.sp : message.fontSize.sp,
                  color: message.text.isEmpty
                      ? message.foregroundColor.withValues(alpha: 0.5)
                      : message.foregroundColor,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: message.alignment,
                maxLines: message.isFitToScreen ? null : 5,
                overflow: message.isFitToScreen
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
