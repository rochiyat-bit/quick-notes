import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quick_note/main.dart';

void main() {
  group('QuickNoteApp Widget Tests', () {
    testWidgets('App should build without errors', (WidgetTester tester) async {
      // Build the app
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      // Verify the app builds successfully
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Home page should display app title', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      // Wait for the widget tree to settle
      await tester.pumpAndSettle();

      // Verify app bar title
      expect(find.text('Quick Notes'), findsOneWidget);
    });

    testWidgets('Bottom navigation should have 4 items', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify bottom navigation bar exists
      expect(find.byType(BottomNavigationBar), findsOneWidget);

      // Verify navigation items
      expect(find.text('Notes'), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
    });

    testWidgets('Floating action button should be present', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify FAB exists
      expect(find.byType(FloatingActionButton), findsOneWidget);
    });

    testWidgets('Should show empty state when no notes', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify empty state message
      expect(find.text('No notes yet'), findsOneWidget);
      expect(
        find.text('Tap the + button to create your first note'),
        findsOneWidget,
      );
    });

    testWidgets('Should navigate to search page when tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Tap on Search navigation item
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();

      // Verify search page is displayed
      expect(find.text('Search'), findsNWidgets(2)); // One in nav, one in app bar
      expect(find.text('Search notes...'), findsOneWidget);
    });

    testWidgets('Should navigate to profile page when tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Tap on Profile navigation item
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      // Verify profile page is displayed
      expect(find.text('Sign in with Google'), findsOneWidget);
    });

    testWidgets('Should navigate to settings page when tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Tap on Settings navigation item
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();

      // Verify settings page is displayed
      expect(find.text('Sync Settings'), findsOneWidget);
      expect(find.text('Auto Sync'), findsOneWidget);
    });

    testWidgets('Settings page should have sync toggles', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Navigate to settings
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();

      // Verify sync settings
      expect(find.text('Auto Sync'), findsOneWidget);
      expect(find.text('Sync only on WiFi'), findsOneWidget);
      expect(find.byType(SwitchListTile), findsNWidgets(2));
    });

    testWidgets('FAB tap should show snackbar (placeholder)', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Tap FAB
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Verify snackbar appears (placeholder behavior)
      expect(find.text('Add note screen'), findsOneWidget);
    });

    testWidgets('Sync button should be in app bar', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify sync button exists
      expect(find.byIcon(Icons.sync), findsOneWidget);
    });

    testWidgets('Tapping sync button should show message', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Tap sync button
      await tester.tap(find.byIcon(Icons.sync));
      await tester.pumpAndSettle();

      // Verify sync message
      expect(find.text('Sync triggered'), findsOneWidget);
    });
  });

  group('Theme Tests', () {
    testWidgets('Should use light theme by default', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));

      expect(materialApp.theme, isNotNull);
      expect(materialApp.darkTheme, isNotNull);
      expect(materialApp.themeMode, ThemeMode.system);
    });
  });

  group('Search Page Tests', () {
    testWidgets('Search field should be present', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Navigate to search
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();

      // Verify search field
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
    });
  });

  group('Profile Page Tests', () {
    testWidgets('Should show sign in button when not authenticated', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: QuickNoteApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Navigate to profile
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      // Verify sign in button
      expect(find.text('Sign in with Google'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });
  });
}
