import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sign_app/presentation/widgets/atoms/custom_text_field.dart';

void main() {
  group('CustomTextField Widget', () {
    testWidgets('should display initial text', (tester) async {
      // Arrange
      const initialText = 'Hello World';

      // Act
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          builder: (context, child) {
            return MaterialApp(
              home: Scaffold(
                body: CustomTextField(
                  initialText: initialText,
                  onChanged: (_) {},
                ),
              ),
            );
          },
        ),
      );

      // Assert
      expect(find.text(initialText), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('should call onChanged when text changes', (tester) async {
      // Arrange
      String? capturedText;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              initialText: '',
              onChanged: (text) => capturedText = text,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'New Text');
      await tester.pump();

      // Assert
      expect(capturedText, 'New Text');
    });

    testWidgets('should support emoji input', (tester) async {
      // Arrange
      const emojiText = 'Hello 👋 World 🌍';
      String? capturedText;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              initialText: '',
              onChanged: (text) => capturedText = text,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), emojiText);
      await tester.pump();

      // Assert
      expect(capturedText, emojiText);
      expect(find.text(emojiText), findsOneWidget);
    });

    testWidgets('should show hint text when empty', (tester) async {
      // Arrange
      const hintText = 'Enter your message';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              initialText: '',
              hintText: hintText,
              onChanged: (_) {},
            ),
          ),
        ),
      );

      // Assert
      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.decoration?.hintText, hintText);
    });

    testWidgets('should be multiline', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              initialText: '',
              onChanged: (_) {},
            ),
          ),
        ),
      );

      // Assert
      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.maxLines, isNull); // null means unlimited lines
      expect(textField.keyboardType, TextInputType.multiline);
    });

    testWidgets('should have proper styling', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              initialText: '',
              onChanged: (_) {},
            ),
          ),
        ),
      );

      // Assert
      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.style?.fontSize, greaterThanOrEqualTo(16.0));
      expect(textField.decoration, isNotNull);
    });
  });
}
