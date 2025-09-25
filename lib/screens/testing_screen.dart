import 'package:flutter/material.dart';
import '../widgets/topic_section.dart';
import '../widgets/code_example.dart';

class TestingScreen extends StatelessWidget {
  const TestingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Testing pada Flutter'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopicSection(
              title: 'Pengertian Testing',
              content: 'Testing adalah proses verifikasi dan validasi bahwa aplikasi Flutter bekerja sesuai dengan spesifikasi dan bebas dari bug. Testing membantu memastikan kualitas aplikasi sebelum dipublikasikan.',
            ),
            
            const TopicSection(
              title: 'Jenis Testing di Flutter',
              content: 'Flutter menyediakan tiga jenis testing utama:',
            ),

            _buildTestingTypes(),

            const TopicSection(
              title: 'Unit Testing - Contoh Implementasi',
              content: 'Unit testing fokus pada testing fungsi atau metode terkecil dalam aplikasi.',
            ),

            const CodeExample(
              title: 'Contoh Class yang akan di-test',
              code: '''// lib/utils/calculator.dart
class Calculator {
  int add(int a, int b) => a + b;
  
  int subtract(int a, int b) => a - b;
  
  int multiply(int a, int b) => a * b;
  
  double divide(int a, int b) {
    if (b == 0) throw ArgumentError('Cannot divide by zero');
    return a / b;
  }
  
  bool isEven(int number) => number % 2 == 0;
}''',
              language: 'dart',
            ),

            const CodeExample(
              title: 'Unit Test Implementation',
              code: '''// test/calculator_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_learning_app/utils/calculator.dart';

void main() {
  group('Calculator Tests', () {
    late Calculator calculator;
    
    setUp(() {
      calculator = Calculator();
    });
    
    test('should add two numbers correctly', () {
      // Arrange
      const int a = 5;
      const int b = 3;
      
      // Act
      final result = calculator.add(a, b);
      
      // Assert
      expect(result, 8);
    });
    
    test('should subtract two numbers correctly', () {
      expect(calculator.subtract(10, 4), 6);
    });
    
    test('should multiply two numbers correctly', () {
      expect(calculator.multiply(3, 4), 12);
    });
    
    test('should divide two numbers correctly', () {
      expect(calculator.divide(10, 2), 5.0);
    });
    
    test('should throw error when dividing by zero', () {
      expect(() => calculator.divide(10, 0), throwsArgumentError);
    });
    
    test('should check if number is even', () {
      expect(calculator.isEven(4), true);
      expect(calculator.isEven(5), false);
    });
  });
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Widget Testing - Contoh Implementasi',
              content: 'Widget testing menguji tampilan dan interaksi widget.',
            ),

            const CodeExample(
              title: 'Widget Test untuk Counter App',
              code: '''// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_learning_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlutterLearningApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
  
  testWidgets('should display Flutter Learning App title', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterLearningApp());
    
    expect(find.text('Flutter Learning App'), findsOneWidget);
  });
  
  testWidgets('should navigate to topic when card is tapped', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterLearningApp());
    
    // Find and tap on Testing card
    await tester.tap(find.text('Testing Flutter'));
    await tester.pumpAndSettle();
    
    // Verify navigation occurred
    expect(find.text('Testing pada Flutter'), findsOneWidget);
  });
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Menjalankan Test',
              content: 'Untuk menjalankan test di Flutter, gunakan command berikut:',
            ),

            const CodeExample(
              title: 'Flutter Test Commands',
              code: '''# Menjalankan semua test
flutter test

# Menjalankan test tertentu
flutter test test/calculator_test.dart

# Menjalankan test dengan coverage
flutter test --coverage

# Menjalankan test dengan verbose output
flutter test --verbose

# Menjalankan widget test saja
flutter test test/widget_test.dart''',
              language: 'bash',
            ),

            _buildTestingBenefits(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTestingTypes() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTestingType(
              icon: Icons.functions,
              title: 'Unit Testing',
              description: 'Menguji fungsi, metode, atau class secara terisolasi',
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _buildTestingType(
              icon: Icons.widgets,
              title: 'Widget Testing',
              description: 'Menguji tampilan dan interaksi widget UI',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _buildTestingType(
              icon: Icons.integration_instructions,
              title: 'Integration Testing',
              description: 'Menguji seluruh aplikasi atau flow yang kompleks',
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestingType({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTestingBenefits() {
    final benefits = [
      'Meningkatkan kualitas aplikasi',
      'Mengurangi bug di production',
      'Meningkatkan stabilitas aplikasi',
      'Memudahkan maintenance code',
      'Memberikan confidence saat refactoring',
      'Dokumentasi behavior aplikasi',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manfaat Testing',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...benefits.map((benefit) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(benefit),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
