import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_learning_app/utils/calculator.dart';

void main() {
  group('Calculator Tests', () {
    late Calculator calculator;
    
    setUp(() {
      calculator = Calculator();
    });
    
    group('Basic Operations', () {
      test('should add two positive numbers correctly', () {
        // Arrange
        const int a = 5;
        const int b = 3;
        
        // Act
        final result = calculator.add(a, b);
        
        // Assert
        expect(result, 8);
      });
      
      test('should add negative numbers correctly', () {
        expect(calculator.add(-5, -3), -8);
        expect(calculator.add(-5, 3), -2);
        expect(calculator.add(5, -3), 2);
      });
      
      test('should subtract two numbers correctly', () {
        expect(calculator.subtract(10, 4), 6);
        expect(calculator.subtract(4, 10), -6);
        expect(calculator.subtract(-5, -3), -2);
      });
      
      test('should multiply two numbers correctly', () {
        expect(calculator.multiply(3, 4), 12);
        expect(calculator.multiply(-3, 4), -12);
        expect(calculator.multiply(-3, -4), 12);
        expect(calculator.multiply(0, 5), 0);
      });
      
      test('should divide two numbers correctly', () {
        expect(calculator.divide(10, 2), 5.0);
        expect(calculator.divide(7, 2), 3.5);
        expect(calculator.divide(-10, 2), -5.0);
      });
      
      test('should throw error when dividing by zero', () {
        expect(() => calculator.divide(10, 0), throwsArgumentError);
      });
    });
    
    group('Number Properties', () {
      test('should check if number is even correctly', () {
        expect(calculator.isEven(4), true);
        expect(calculator.isEven(5), false);
        expect(calculator.isEven(0), true);
        expect(calculator.isEven(-4), true);
        expect(calculator.isEven(-5), false);
      });
      
      test('should check if number is odd correctly', () {
        expect(calculator.isOdd(4), false);
        expect(calculator.isOdd(5), true);
        expect(calculator.isOdd(0), false);
        expect(calculator.isOdd(-4), false);
        expect(calculator.isOdd(-5), true);
      });
    });
    
    group('Advanced Operations', () {
      test('should calculate power correctly', () {
        expect(calculator.power(2, 3), 8.0);
        expect(calculator.power(5, 0), 1.0);
        expect(calculator.power(10, 1), 10.0);
        expect(calculator.power(-2, 3), -8.0);
      });
      
      test('should throw error for negative exponent', () {
        expect(() => calculator.power(2, -1), throwsArgumentError);
      });
      
      test('should calculate factorial correctly', () {
        expect(calculator.factorial(0), 1);
        expect(calculator.factorial(1), 1);
        expect(calculator.factorial(5), 120);
        expect(calculator.factorial(4), 24);
      });
      
      test('should throw error for negative factorial', () {
        expect(() => calculator.factorial(-1), throwsArgumentError);
      });
      
      test('should calculate percentage correctly', () {
        expect(calculator.percentage(100, 20), 20.0);
        expect(calculator.percentage(50, 10), 5.0);
        expect(calculator.percentage(200, 50), 100.0);
      });
    });
    
    group('List Operations', () {
      test('should calculate average correctly', () {
        expect(calculator.average([1, 2, 3, 4, 5]), 3.0);
        expect(calculator.average([10, 20]), 15.0);
        expect(calculator.average([5]), 5.0);
      });
      
      test('should throw error for empty list average', () {
        expect(() => calculator.average([]), throwsArgumentError);
      });
      
      test('should find maximum number correctly', () {
        expect(calculator.max([1, 5, 3, 2, 4]), 5);
        expect(calculator.max([10]), 10);
        expect(calculator.max([-1, -5, -3]), -1);
      });
      
      test('should throw error for empty list max', () {
        expect(() => calculator.max([]), throwsArgumentError);
      });
      
      test('should find minimum number correctly', () {
        expect(calculator.min([1, 5, 3, 2, 4]), 1);
        expect(calculator.min([10]), 10);
        expect(calculator.min([-1, -5, -3]), -5);
      });
      
      test('should throw error for empty list min', () {
        expect(() => calculator.min([]), throwsArgumentError);
      });
    });
    
    group('Edge Cases', () {
      test('should handle zero in operations', () {
        expect(calculator.add(0, 5), 5);
        expect(calculator.subtract(0, 5), -5);
        expect(calculator.multiply(0, 5), 0);
        expect(calculator.divide(0, 5), 0.0);
      });
      
      test('should handle large numbers', () {
        expect(calculator.add(999999, 1), 1000000);
        expect(calculator.multiply(1000, 1000), 1000000);
      });
      
      test('should handle negative numbers in all operations', () {
        expect(calculator.add(-10, -5), -15);
        expect(calculator.subtract(-10, -5), -5);
        expect(calculator.multiply(-10, -5), 50);
        expect(calculator.divide(-10, -5), 2.0);
      });
    });
    
    group('Performance Tests', () {
      test('should handle large factorial calculation', () {
        // Test that factorial calculation completes in reasonable time
        final stopwatch = Stopwatch()..start();
        final result = calculator.factorial(10);
        stopwatch.stop();
        
        expect(result, 3628800);
        expect(stopwatch.elapsedMilliseconds, lessThan(100));
      });
      
      test('should handle large list operations', () {
        final largeList = List.generate(1000, (index) => index);
        
        final stopwatch = Stopwatch()..start();
        final avg = calculator.average(largeList);
        final max = calculator.max(largeList);
        final min = calculator.min(largeList);
        stopwatch.stop();
        
        expect(avg, 499.5);
        expect(max, 999);
        expect(min, 0);
        expect(stopwatch.elapsedMilliseconds, lessThan(50));
      });
    });
  });
  
  group('Integration Tests', () {
    test('should perform complex calculations', () {
      final calculator = Calculator();
      
      // Calculate: (5 + 3) * 2^3 / 4 = 8 * 8 / 4 = 16
      final step1 = calculator.add(5, 3); // 8
      final step2 = calculator.power(2, 3); // 8.0
      final step3 = calculator.multiply(step1, step2.toInt()); // 64
      final result = calculator.divide(step3, 4); // 16.0
      
      expect(result, 16.0);
    });
    
    test('should handle mixed operations with error handling', () {
      final calculator = Calculator();
      
      expect(() {
        final result = calculator.add(10, 5);
        calculator.divide(result, 0); // Should throw error
      }, throwsArgumentError);
    });
  });
}
