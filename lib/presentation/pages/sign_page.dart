import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sign_app/core/utils/haptic_utils.dart';
import 'package:sign_app/presentation/view_models/sign_view_model.dart';
import 'package:sign_app/presentation/widgets/templates/sign_layout.dart';

class SignPage extends ConsumerWidget {
  const SignPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(signViewModelProvider);
    final viewModel = ref.read(signViewModelProvider.notifier);

    if (state.errorMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        HapticUtils.errorFeedback();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.errorMessage!),
            backgroundColor: Theme.of(context).colorScheme.error,
            action: SnackBarAction(
              label: 'Dismiss',
              textColor: Theme.of(context).colorScheme.onError,
              onPressed: viewModel.clearError,
            ),
          ),
        );
      });
    }

    if (state.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return SignLayout(
      initialMessage: state.message,
      initialDisplaySettings: state.displaySettings,
      onMessageChanged: viewModel.updateMessage,
      onDisplaySettingsChanged: viewModel.updateDisplaySettings,
      startInDisplayMode: state.message.text.isNotEmpty,
    );
  }
}
