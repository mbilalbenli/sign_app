import 'package:flutter/material.dart';
import 'package:sign_app/core/constants/app_constants.dart';
import 'package:sign_app/core/utils/logger.dart';
import 'package:sign_app/domain/entities/display_settings.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/presentation/widgets/organisms/display_view.dart';
import 'package:sign_app/presentation/widgets/organisms/edit_panel.dart';

class SignLayout extends StatefulWidget {
  const SignLayout({
    required this.initialMessage,
    required this.initialDisplaySettings,
    required this.onMessageChanged,
    required this.onDisplaySettingsChanged,
    this.startInDisplayMode = false,
    super.key,
  });

  final Message initialMessage;
  final DisplaySettings initialDisplaySettings;
  final ValueChanged<Message> onMessageChanged;
  final ValueChanged<DisplaySettings> onDisplaySettingsChanged;
  final bool startInDisplayMode;

  @override
  State<SignLayout> createState() => _SignLayoutState();
}

class _SignLayoutState extends State<SignLayout> with SingleTickerProviderStateMixin {
  late bool _isDisplayMode;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Message _currentMessage;
  late DisplaySettings _currentDisplaySettings;

  @override
  void initState() {
    super.initState();
    _isDisplayMode = widget.startInDisplayMode;
    _currentMessage = widget.initialMessage;
    _currentDisplaySettings = widget.initialDisplaySettings;

    _animationController = AnimationController(
      duration: AppConstants.modeSwitchDuration,
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    if (_isDisplayMode) {
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _switchMode() {
    final previousMode = _isDisplayMode ? 'Display' : 'Edit';
    final newMode = !_isDisplayMode ? 'Display' : 'Edit';

    AppLogger.modeChange(previousMode, newMode);
    AppLogger.action('User tapped to switch mode', tag: 'UI');

    setState(() {
      _isDisplayMode = !_isDisplayMode;
      if (_isDisplayMode) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _handleMessageChange(Message message) {
    setState(() {
      _currentMessage = message;
    });
    widget.onMessageChanged(message);
  }

  void _handleDisplaySettingsChange(DisplaySettings settings) {
    setState(() {
      _currentDisplaySettings = settings;
    });
    widget.onDisplaySettingsChanged(settings);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            Offstage(
              offstage: _isDisplayMode,
              child: EditPanel(
                message: _currentMessage,
                onMessageChanged: _handleMessageChange,
                onSwitchToDisplay: _switchMode,
              ),
            ),
            if (_isDisplayMode)
              FadeTransition(
                opacity: _fadeAnimation,
                child: DisplayView(
                  message: _currentMessage,
                  displaySettings: _currentDisplaySettings,
                  onSwitchToEdit: _switchMode,
                  onDisplaySettingsChanged: _handleDisplaySettingsChange,
                ),
              ),
          ],
        );
      },
    );
  }
}
