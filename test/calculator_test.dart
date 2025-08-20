import 'package:flutter_test/flutter_test.dart';
import 'package:my_flutter_app/calculator_extensions.dart';

void main() {
  group('CalculatorExtensions Tests', () {
    
    group('Basic Math Operations', () {
      test('squareRoot should calculate square root correctly', () {
        expect(CalculatorExtensions.squareRoot(16), 4.0);
        expect(CalculatorExtensions.squareRoot(25), 5.0);
        expect(CalculatorExtensions.squareRoot(0), 0.0);
      });
      
      test('squareRoot should throw error for negative numbers', () {
        expect(() => CalculatorExtensions.squareRoot(-1), throwsArgumentError);
      });
      
      test('square should calculate square correctly', () {
        expect(CalculatorExtensions.square(5), 25.0);
        expect(CalculatorExtensions.square(-3), 9.0);
        expect(CalculatorExtensions.square(0), 0.0);
      });
      
      test('cube should calculate cube correctly', () {
        expect(CalculatorExtensions.cube(3), 27.0);
        expect(CalculatorExtensions.cube(-2), -8.0);
        expect(CalculatorExtensions.cube(0), 0.0);
      });
    });
    
    group('Factorial Tests', () {
      test('factorial should calculate correctly', () {
        expect(CalculatorExtensions.factorial(0), 1);
        expect(CalculatorExtensions.factorial(1), 1);
        expect(CalculatorExtensions.factorial(5), 120);
        expect(CalculatorExtensions.factorial(10), 3628800);
      });
      
      test('factorial should throw error for negative numbers', () {
        expect(() => CalculatorExtensions.factorial(-1), throwsArgumentError);
      });
    });
    
    group('Percentage Tests', () {
      test('percentage should calculate correctly', () {
        expect(CalculatorExtensions.percentage(100, 50), 50.0);
        expect(CalculatorExtensions.percentage(200, 25), 50.0);
        expect(CalculatorExtensions.percentage(0, 100), 0.0);
      });
    });
    
    group('Reciprocal Tests', () {
      test('reciprocal should calculate correctly', () {
        expect(CalculatorExtensions.reciprocal(2), 0.5);
        expect(CalculatorExtensions.reciprocal(10), 0.1);
        expect(CalculatorExtensions.reciprocal(-4), -0.25);
      });
      
      test('reciprocal should throw error for zero', () {
        expect(() => CalculatorExtensions.reciprocal(0), throwsArgumentError);
      });
    });
    
    group('Absolute Value Tests', () {
      test('absolute should return positive value', () {
        expect(CalculatorExtensions.absolute(-5), 5.0);
        expect(CalculatorExtensions.absolute(5), 5.0);
        expect(CalculatorExtensions.absolute(0), 0.0);
        expect(CalculatorExtensions.absolute(-3.14), 3.14);
      });
    });
    
    group('Logarithm Tests', () {
      test('log10 should calculate correctly', () {
        expect(CalculatorExtensions.log10(100), closeTo(2.0, 0.001));
        expect(CalculatorExtensions.log10(1000), closeTo(3.0, 0.001));
        expect(CalculatorExtensions.log10(1), closeTo(0.0, 0.001));
      });
      
      test('log10 should throw error for non-positive numbers', () {
        expect(() => CalculatorExtensions.log10(0), throwsArgumentError);
        expect(() => CalculatorExtensions.log10(-1), throwsArgumentError);
      });
      
      test('ln should calculate correctly', () {
        expect(CalculatorExtensions.ln(1), closeTo(0.0, 0.001));
        expect(CalculatorExtensions.ln(2.718), closeTo(1.0, 0.001));
      });
      
      test('ln should throw error for non-positive numbers', () {
        expect(() => CalculatorExtensions.ln(0), throwsArgumentError);
        expect(() => CalculatorExtensions.ln(-1), throwsArgumentError);
      });
    });
    
    group('Trigonometric Tests', () {
      test('sin should calculate correctly', () {
        expect(CalculatorExtensions.sin(0), closeTo(0.0, 0.001));
        expect(CalculatorExtensions.sin(3.14159 / 2), closeTo(1.0, 0.001));
        expect(CalculatorExtensions.sin(3.14159), closeTo(0.0, 0.001));
      });
      
      test('cos should calculate correctly', () {
        expect(CalculatorExtensions.cos(0), closeTo(1.0, 0.001));
        expect(CalculatorExtensions.cos(3.14159 / 2), closeTo(0.0, 0.001));
        expect(CalculatorExtensions.cos(3.14159), closeTo(-1.0, 0.001));
      });
      
      test('tan should calculate correctly', () {
        expect(CalculatorExtensions.tan(0), closeTo(0.0, 0.001));
        expect(CalculatorExtensions.tan(3.14159 / 4), closeTo(1.0, 0.001));
      });
    });
    
    group('Angle Conversion Tests', () {
      test('degreesToRadians should convert correctly', () {
        expect(CalculatorExtensions.degreesToRadians(0), 0.0);
        expect(CalculatorExtensions.degreesToRadians(180), closeTo(3.14159, 0.001));
        expect(CalculatorExtensions.degreesToRadians(360), closeTo(6.28318, 0.001));
      });
      
      test('radiansToDegrees should convert correctly', () {
        expect(CalculatorExtensions.radiansToDegrees(0), 0.0);
        expect(CalculatorExtensions.radiansToDegrees(3.14159), closeTo(180.0, 0.001));
        expect(CalculatorExtensions.radiansToDegrees(6.28318), closeTo(360.0, 0.001));
      });
    });
    
    group('Geometry Tests', () {
      test('circleArea should calculate correctly', () {
        expect(CalculatorExtensions.circleArea(1), closeTo(3.14159, 0.001));
        expect(CalculatorExtensions.circleArea(5), closeTo(78.5398, 0.001));
        expect(CalculatorExtensions.circleArea(0), 0.0);
      });
      
      test('circleArea should throw error for negative radius', () {
        expect(() => CalculatorExtensions.circleArea(-1), throwsArgumentError);
      });
      
      test('circleCircumference should calculate correctly', () {
        expect(CalculatorExtensions.circleCircumference(1), closeTo(6.28318, 0.001));
        expect(CalculatorExtensions.circleCircumference(5), closeTo(31.4159, 0.001));
        expect(CalculatorExtensions.circleCircumference(0), 0.0);
      });
      
      test('circleCircumference should throw error for negative radius', () {
        expect(() => CalculatorExtensions.circleCircumference(-1), throwsArgumentError);
      });
      
      test('rectangleArea should calculate correctly', () {
        expect(CalculatorExtensions.rectangleArea(5, 3), 15.0);
        expect(CalculatorExtensions.rectangleArea(10, 7), 70.0);
        expect(CalculatorExtensions.rectangleArea(0, 5), 0.0);
      });
      
      test('rectangleArea should throw error for negative dimensions', () {
        expect(() => CalculatorExtensions.rectangleArea(-1, 5), throwsArgumentError);
        expect(() => CalculatorExtensions.rectangleArea(5, -1), throwsArgumentError);
      });
      
      test('triangleArea should calculate correctly', () {
        expect(CalculatorExtensions.triangleArea(3, 4, 5), 6.0);
        expect(CalculatorExtensions.triangleArea(5, 5, 5), closeTo(10.8253, 0.001));
      });
      
      test('triangleArea should throw error for invalid triangle', () {
        expect(() => CalculatorExtensions.triangleArea(1, 1, 3), throwsArgumentError);
        expect(() => CalculatorExtensions.triangleArea(-1, 2, 3), throwsArgumentError);
      });
    });
    
    group('Statistics Tests', () {
      test('average should calculate correctly', () {
        expect(CalculatorExtensions.average([1, 2, 3, 4, 5]), 3.0);
        expect(CalculatorExtensions.average([10, 20, 30]), 20.0);
        expect(CalculatorExtensions.average([5]), 5.0);
      });
      
      test('average should throw error for empty list', () {
        expect(() => CalculatorExtensions.average([]), throwsArgumentError);
      });
      
      test('median should calculate correctly', () {
        expect(CalculatorExtensions.median([1, 3, 5, 7, 9]), 5.0);
        expect(CalculatorExtensions.median([1, 2, 3, 4]), 2.5);
        expect(CalculatorExtensions.median([5]), 5.0);
      });
      
      test('median should throw error for empty list', () {
        expect(() => CalculatorExtensions.median([]), throwsArgumentError);
      });
    });
    
    group('Number Theory Tests', () {
      test('gcd should calculate correctly', () {
        expect(CalculatorExtensions.gcd(48, 18), 6);
        expect(CalculatorExtensions.gcd(54, 24), 6);
        expect(CalculatorExtensions.gcd(7, 13), 1);
        expect(CalculatorExtensions.gcd(0, 5), 5);
      });
      
      test('lcm should calculate correctly', () {
        expect(CalculatorExtensions.lcm(12, 18), 36);
        expect(CalculatorExtensions.lcm(8, 12), 24);
        expect(CalculatorExtensions.lcm(0, 5), 0);
      });
      
      test('isPrime should work correctly', () {
        expect(CalculatorExtensions.isPrime(2), true);
        expect(CalculatorExtensions.isPrime(3), true);
        expect(CalculatorExtensions.isPrime(4), false);
        expect(CalculatorExtensions.isPrime(17), true);
        expect(CalculatorExtensions.isPrime(25), false);
        expect(CalculatorExtensions.isPrime(1), false);
        expect(CalculatorExtensions.isPrime(0), false);
        expect(CalculatorExtensions.isPrime(-1), false);
      });
      
      test('generatePrimes should work correctly', () {
        expect(CalculatorExtensions.generatePrimes(10), [2, 3, 5, 7]);
        expect(CalculatorExtensions.generatePrimes(20), [2, 3, 5, 7, 11, 13, 17, 19]);
        expect(CalculatorExtensions.generatePrimes(1), []);
        expect(CalculatorExtensions.generatePrimes(0), []);
      });
    });
  });
  
  group('NumberUtils Tests', () {
    
    test('formatNumber should format correctly', () {
      expect(NumberUtils.formatNumber(3.14159, 2), '3.14');
      expect(NumberUtils.formatNumber(10.0, 0), '10');
      expect(NumberUtils.formatNumber(0.123456, 4), '0.1235');
    });
    
    test('isInteger should work correctly', () {
      expect(NumberUtils.isInteger(5.0), true);
      expect(NumberUtils.isInteger(5.5), false);
      expect(NumberUtils.isInteger(0.0), true);
      expect(NumberUtils.isInteger(-3.0), true);
    });
    
    test('roundTo should round correctly', () {
      expect(NumberUtils.roundTo(3.14159, 2), 3.14);
      expect(NumberUtils.roundTo(3.14159, 0), 3.0);
      expect(NumberUtils.roundTo(3.14159, 4), 3.1416);
    });
    
    test('isInRange should work correctly', () {
      expect(NumberUtils.isInRange(5, 1, 10), true);
      expect(NumberUtils.isInRange(1, 1, 10), true);
      expect(NumberUtils.isInRange(10, 1, 10), true);
      expect(NumberUtils.isInRange(0, 1, 10), false);
      expect(NumberUtils.isInRange(11, 1, 10), false);
    });
    
    test('clamp should work correctly', () {
      expect(NumberUtils.clamp(5, 1, 10), 5.0);
      expect(NumberUtils.clamp(0, 1, 10), 1.0);
      expect(NumberUtils.clamp(15, 1, 10), 10.0);
      expect(NumberUtils.clamp(-5, 1, 10), 1.0);
    });
  });
}
