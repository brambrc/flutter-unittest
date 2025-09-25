/// A simple calculator class to demonstrate unit testing
class Calculator {
  /// Adds two integers and returns the result
  int add(int a, int b) => a + b;
  
  /// Subtracts the second integer from the first and returns the result
  int subtract(int a, int b) => a - b;
  
  /// Multiplies two integers and returns the result
  int multiply(int a, int b) => a * b;
  
  /// Divides the first integer by the second and returns the result
  /// Throws [ArgumentError] if the divisor is zero
  double divide(int a, int b) {
    if (b == 0) {
      throw ArgumentError('Cannot divide by zero');
    }
    return a / b;
  }
  
  /// Checks if a number is even
  bool isEven(int number) => number % 2 == 0;
  
  /// Checks if a number is odd
  bool isOdd(int number) => number % 2 != 0;
  
  /// Calculates the power of a base number
  double power(int base, int exponent) {
    if (exponent < 0) {
      throw ArgumentError('Exponent cannot be negative');
    }
    
    if (exponent == 0) return 1.0;
    
    double result = 1.0;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    return result;
  }
  
  /// Calculates the factorial of a number
  int factorial(int n) {
    if (n < 0) {
      throw ArgumentError('Factorial is not defined for negative numbers');
    }
    
    if (n == 0 || n == 1) return 1;
    
    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }
  
  /// Calculates the percentage of a value
  double percentage(double value, double percent) {
    return (value * percent) / 100;
  }
  
  /// Calculates the average of a list of numbers
  double average(List<int> numbers) {
    if (numbers.isEmpty) {
      throw ArgumentError('Cannot calculate average of empty list');
    }
    
    int sum = numbers.reduce((a, b) => a + b);
    return sum / numbers.length;
  }
  
  /// Finds the maximum number in a list
  int max(List<int> numbers) {
    if (numbers.isEmpty) {
      throw ArgumentError('Cannot find max of empty list');
    }
    
    return numbers.reduce((a, b) => a > b ? a : b);
  }
  
  /// Finds the minimum number in a list
  int min(List<int> numbers) {
    if (numbers.isEmpty) {
      throw ArgumentError('Cannot find min of empty list');
    }
    
    return numbers.reduce((a, b) => a < b ? a : b);
  }
}
