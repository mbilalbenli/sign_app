import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/haptic_utils.dart';
import 'package:sign_app/core/utils/logger.dart';
import 'package:sign_app/core/utils/screen_utils.dart';
import 'package:sign_app/domain/entities/display_settings.dart';
import 'package:sign_app/domain/entities/message.dart';

class DisplayView extends StatefulWidget {
  const DisplayView({
    required this.message,
    required this.displaySettings,
    required this.onSwitchToEdit,
    required this.onDisplaySettingsChanged,
    super.key,
  });

  final Message message;
  final DisplaySettings displaySettings;
  final VoidCallback onSwitchToEdit;
  final ValueChanged<DisplaySettings> onDisplaySettingsChanged;

  @override
  State<DisplayView> createState() => _DisplayViewState();
}

class _DisplayViewState extends State<DisplayView> {
  @override
  void initState() {
    super.initState();
    AppLogger.info('Display view initialized', tag: 'DISPLAY_VIEW');
    _applyDisplaySettings();
  }

  @override
  void didUpdateWidget(DisplayView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.displaySettings != widget.displaySettings) {
      AppLogger.debug('Display settings changed, reapplying', tag: 'DISPLAY_VIEW');
      _applyDisplaySettings();
    }
  }

  @override
  void dispose() {
    AppLogger.info('Display view disposing, resetting display mode', tag: 'DISPLAY_VIEW');
    ScreenUtils.resetDisplayMode();
    super.dispose();
  }

  Future<void> _applyDisplaySettings() async {
    await ScreenUtils.configureDisplayMode(
      immersiveMode: widget.displaySettings.isImmersiveMode,
      keepAwake: widget.displaySettings.isWakeLockEnabled,
      brightness: widget.displaySettings.previousBrightness > 0
          ? widget.displaySettings.previousBrightness
          : null,
      orientation: widget.displaySettings.currentOrientation,
    );
  }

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
        return Alignment.centerLeft; // Justify needs full width
    }
  }

  double _calculateFontSize(BoxConstraints constraints) {
    if (!widget.message.isFitToScreen) {
      return widget.message.fontSize;
    }

    final text = widget.message.text.isEmpty ? ' ' : widget.message.text;
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(fontSize: 1),
      ),
      textDirection: TextDirection.ltr,
      textAlign: widget.message.alignment,
    )
      ..layout();

    final textWidth = painter.width;
    final textHeight = painter.height;

    final maxWidth = constraints.maxWidth * 0.9;
    final maxHeight = constraints.maxHeight * 0.9;

    final widthRatio = maxWidth / textWidth;
    final heightRatio = maxHeight / (textHeight * (text.split('\n').length));

    final calculatedSize = (widthRatio < heightRatio ? widthRatio : heightRatio)
        .clamp(AppConstants.minFontSize, 500)
        .toDouble();

    return calculatedSize;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.message.backgroundColor,
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              AppLogger.action('Single tap - switching to edit mode', tag: 'DISPLAY_VIEW');
              HapticUtils.lightImpact();
              widget.onSwitchToEdit();
            },
            onDoubleTap: () {
              final newImmersive = !widget.displaySettings.isImmersiveMode;
              AppLogger.action('Double tap - toggling immersive mode: $newImmersive', tag: 'DISPLAY_VIEW');
              HapticUtils.mediumImpact();
              final newSettings = widget.displaySettings.copyWith(
                isImmersiveMode: newImmersive,
              );
              widget.onDisplaySettingsChanged(newSettings);
            },
            child: ColoredBox(
              color: widget.message.backgroundColor,
              child: SafeArea(
                top: !widget.displaySettings.isImmersiveMode,
                bottom: !widget.displaySettings.isImmersiveMode,
                child: Padding(
                  padding: EdgeInsets.all(AppConstants.paddingLarge.w),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final fontSize = _calculateFontSize(constraints);
                      return Align(
                        alignment: _getAlignment(widget.message.alignment),
                        child: AnimatedDefaultTextStyle(
                          duration: AppConstants.animationNormal,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: widget.message.foregroundColor,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                          ),
                          child: Text(
                            widget.message.text.isEmpty
                                ? 'Tap to edit'
                                : widget.message.text,
                            textAlign: widget.message.alignment,
                            softWrap: true,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          if (!widget.displaySettings.isImmersiveMode)
            Positioned(
              top: MediaQuery.of(context).padding.top + 16.h,
              right: 16.w,
              child: _ControlPanel(
                displaySettings: widget.displaySettings,
                onDisplaySettingsChanged: widget.onDisplaySettingsChanged,
                onSwitchToEdit: widget.onSwitchToEdit,
              ),
            ),
        ],
      ),
    );
  }
}

class _ControlPanel extends StatelessWidget {
  const _ControlPanel({
    required this.displaySettings,
    required this.onDisplaySettingsChanged,
    required this.onSwitchToEdit,
  });

  final DisplaySettings displaySettings;
  final ValueChanged<DisplaySettings> onDisplaySettingsChanged;
  final VoidCallback onSwitchToEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ControlButton(
                icon: Icons.edit,
                tooltip: 'Edit Mode',
                onPressed: () {
                  AppLogger.action('Edit button pressed', tag: 'CONTROL_PANEL');
                  HapticUtils.modeSwitchFeedback();
                  onSwitchToEdit();
                },
              ),
              SizedBox(width: 8.w),
              _ControlButton(
                icon: displaySettings.isWakeLockEnabled
                    ? Icons.visibility
                    : Icons.visibility_off,
                tooltip: displaySettings.isWakeLockEnabled
                    ? 'Allow Sleep'
                    : 'Keep Awake',
                onPressed: () {
                  final newKeepAwake = !displaySettings.isWakeLockEnabled;
                  AppLogger.action('Wake lock toggled: $newKeepAwake', tag: 'CONTROL_PANEL');
                  HapticUtils.selectionClick();
                  onDisplaySettingsChanged(
                    displaySettings.copyWith(
                      isWakeLockEnabled: newKeepAwake,
                    ),
                  );
                },
              ),
              SizedBox(width: 8.w),
              _ControlButton(
                icon: displaySettings.currentOrientation ==
                        DeviceOrientation.portraitUp
                    ? Icons.screen_rotation
                    : Icons.screen_lock_rotation,
                tooltip: displaySettings.currentOrientation ==
                        DeviceOrientation.portraitUp
                    ? 'Landscape'
                    : 'Portrait',
                onPressed: () {
                  final newOrientation = displaySettings.currentOrientation ==
                          DeviceOrientation.portraitUp
                      ? DeviceOrientation.landscapeLeft
                      : DeviceOrientation.portraitUp;
                  AppLogger.action('Orientation changed: $newOrientation', tag: 'CONTROL_PANEL');
                  HapticUtils.selectionClick();
                  onDisplaySettingsChanged(
                    displaySettings.copyWith(
                      currentOrientation: newOrientation,
                    ),
                  );
                },
              ),
              SizedBox(width: 8.w),
              _ControlButton(
                icon: displaySettings.isImmersiveMode
                    ? Icons.fullscreen_exit
                    : Icons.fullscreen,
                tooltip: displaySettings.isImmersiveMode
                    ? 'Exit Fullscreen'
                    : 'Fullscreen',
                onPressed: () {
                  final newImmersive = !displaySettings.isImmersiveMode;
                  AppLogger.action('Immersive mode toggled: $newImmersive', tag: 'CONTROL_PANEL');
                  HapticUtils.selectionClick();
                  onDisplaySettingsChanged(
                    displaySettings.copyWith(
                      isImmersiveMode: newImmersive,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
        child: Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall.r),
          ),
          child: Icon(
            icon,
            size: 20.sp,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
