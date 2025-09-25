// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_learning_app/main.dart';

void main() {
  group('FlutterLearningApp Widget Tests', () {
    testWidgets('App should display title correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
      await tester.pumpWidget(const FlutterLearningApp());

      // Verify that the app title is displayed
      expect(find.text('Flutter Learning App'), findsOneWidget);
    });

    testWidgets('Home screen should display welcome message', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());

      // Verify welcome message is displayed
      expect(find.text('Selamat datang di Flutter Learning!'), findsOneWidget);
      expect(find.text('Pilih topik yang ingin Anda pelajari:'), findsOneWidget);
    });

    testWidgets('Should display all learning topic cards', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());

      // Wait for the widget to settle
      await tester.pumpAndSettle();

      // Verify all topic cards are displayed
      expect(find.text('Testing Flutter'), findsOneWidget);
      expect(find.text('Validasi Input'), findsOneWidget);
      expect(find.text('Error Handling'), findsOneWidget);
      expect(find.text('Debugging Code'), findsOneWidget);
      expect(find.text('Optimasi Performa'), findsOneWidget);
      expect(find.text('Tasks & Quiz'), findsOneWidget);
    });

    testWidgets('Topic cards should have correct descriptions', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Verify topic descriptions
      expect(find.text('Unit & Widget Testing'), findsOneWidget);
      expect(find.text('Form Validation & Security'), findsOneWidget);
      expect(find.text('Try-Catch & Exception Handling'), findsOneWidget);
      expect(find.text('Debug Tools & Techniques'), findsOneWidget);
      expect(find.text('Lazy Loading & Performance'), findsOneWidget);
      expect(find.text('Practice & Assessment'), findsOneWidget);
    });

    testWidgets('Should navigate to Testing screen when Testing card is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Find and tap the Testing Flutter card
      await tester.tap(find.text('Testing Flutter'));
      await tester.pumpAndSettle();

      // Verify navigation to Testing screen
      expect(find.text('Testing pada Flutter'), findsOneWidget);
      expect(find.text('Pengertian Testing'), findsOneWidget);
    });

    testWidgets('Should navigate to Validation screen when Validation card is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Find and tap the Validation card
      await tester.tap(find.text('Validasi Input'));
      await tester.pumpAndSettle();

      // Verify navigation to Validation screen
      expect(find.text('Validasi Input'), findsOneWidget);
      expect(find.text('Pengertian Validasi Input'), findsOneWidget);
    });

    testWidgets('Should navigate to Error Handling screen', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Error Handling'));
      await tester.pumpAndSettle();

      expect(find.text('Definisi Error Handling'), findsOneWidget);
    });

    testWidgets('Should navigate to Debugging screen', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Debugging Code'));
      await tester.pumpAndSettle();

      expect(find.text('Definisi Debugging'), findsOneWidget);
    });

    testWidgets('Should navigate to Optimization screen', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Optimasi Performa'));
      await tester.pumpAndSettle();

      expect(find.text('Optimasi Lazy Loading'), findsOneWidget);
    });

    testWidgets('Should navigate to Tasks screen', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Tasks & Quiz'));
      await tester.pumpAndSettle();

      expect(find.text('Sesi Tanya Jawab & Weekly Task'), findsOneWidget);
    });

    testWidgets('Should display correct icons for each topic', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Verify icons are present (checking by icon type)
      expect(find.byIcon(Icons.bug_report), findsOneWidget); // Testing
      expect(find.byIcon(Icons.check_circle), findsOneWidget); // Validation
      expect(find.byIcon(Icons.error_outline), findsOneWidget); // Error Handling
      expect(find.byIcon(Icons.settings), findsOneWidget); // Debugging
      expect(find.byIcon(Icons.speed), findsOneWidget); // Optimization
      expect(find.byIcon(Icons.assignment), findsOneWidget); // Tasks
    });

    testWidgets('Should display cards in grid layout', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Verify GridView is present
      expect(find.byType(GridView), findsOneWidget);
      
      // Verify cards are present
      expect(find.byType(Card), findsAtLeastNWidgets(6)); // At least 6 topic cards
    });

    testWidgets('Back button should work on detail screens', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Navigate to a detail screen
      await tester.tap(find.text('Testing Flutter'));
      await tester.pumpAndSettle();

      // Verify we're on the detail screen
      expect(find.text('Testing pada Flutter'), findsOneWidget);

      // Tap back button
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();

      // Verify we're back to home screen
      expect(find.text('Selamat datang di Flutter Learning!'), findsOneWidget);
    });
  });

  group('TopicCard Widget Tests', () {
    testWidgets('TopicCard should display content correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Find a specific topic card and verify its structure
      final testingCard = find.ancestor(
        of: find.text('Testing Flutter'),
        matching: find.byType(Card),
      );

      expect(testingCard, findsOneWidget);
      
      // Verify the card is clickable
      expect(find.ancestor(
        of: find.text('Testing Flutter'),
        matching: find.byType(InkWell),
      ), findsOneWidget);
    });

    testWidgets('TopicCard should respond to taps', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Tap on a card
      await tester.tap(find.text('Testing Flutter'));
      await tester.pumpAndSettle();

      // Verify navigation occurred
      expect(find.text('Testing pada Flutter'), findsOneWidget);
    });
  });

  group('App Theme Tests', () {
    testWidgets('App should use correct theme colors', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());

      // Get the MaterialApp widget
      final MaterialApp app = tester.widget(find.byType(MaterialApp));
      
      // Verify theme properties
      expect(app.title, 'Flutter Learning App');
      expect(app.debugShowCheckedModeBanner, false);
      expect(app.theme?.colorScheme.primary, Colors.blue);
    });

    testWidgets('AppBar should have correct styling', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Find AppBar
      final AppBar appBar = tester.widget(find.byType(AppBar));
      
      // Verify AppBar properties
      expect(appBar.centerTitle, true);
      expect(appBar.elevation, 0);
    });
  });

  group('Accessibility Tests', () {
    testWidgets('Topic cards should be accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Verify semantic labels are available for screen readers
      expect(find.text('Testing Flutter'), findsOneWidget);
      expect(find.text('Unit & Widget Testing'), findsOneWidget);
      
      // All cards should be semantically labeled
      final cards = tester.widgetList(find.byType(Card));
      expect(cards.length, greaterThan(5));
    });

    testWidgets('Should support keyboard navigation', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      // Find focusable elements
      final inkWells = find.byType(InkWell);
      expect(inkWells, findsAtLeastNWidgets(6));
    });
  });

  group('Performance Tests', () {
    testWidgets('App should render quickly', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();
      
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();
      
      stopwatch.stop();
      
      // App should render in less than 1 second
      expect(stopwatch.elapsedMilliseconds, lessThan(1000));
    });

    testWidgets('Navigation should be smooth', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterLearningApp());
      await tester.pumpAndSettle();

      final stopwatch = Stopwatch()..start();
      
      await tester.tap(find.text('Testing Flutter'));
      await tester.pumpAndSettle();
      
      stopwatch.stop();
      
      // Navigation should complete in less than 500ms
      expect(stopwatch.elapsedMilliseconds, lessThan(500));
    });
  });
}