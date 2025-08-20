import '../lib/calculator_extensions.dart';

/// Примеры использования расширений калькулятора
void main() {
  print('=== Примеры использования расширений калькулятора ===\n');
  
  // Базовые математические операции
  print('1. Базовые математические операции:');
  print('   Квадратный корень из 16: ${CalculatorExtensions.squareRoot(16)}');
  print('   Квадрат числа 5: ${CalculatorExtensions.square(5)}');
  print('   Куб числа 3: ${CalculatorExtensions.cube(3)}');
  print('   Факториал 5: ${CalculatorExtensions.factorial(5)}');
  print('   25% от 200: ${CalculatorExtensions.percentage(200, 25)}');
  print('   Обратное число для 4: ${CalculatorExtensions.reciprocal(4)}');
  print('   Модуль -7: ${CalculatorExtensions.absolute(-7)}');
  print('');
  
  // Логарифмы
  print('2. Логарифмы:');
  print('   log₁₀(100): ${CalculatorExtensions.log10(100)}');
  print('   ln(2.718): ${CalculatorExtensions.ln(2.718)}');
  print('');
  
  // Тригонометрия
  print('3. Тригонометрия:');
  print('   sin(0): ${CalculatorExtensions.sin(0)}');
  print('   cos(π/2): ${CalculatorExtensions.cos(3.14159 / 2)}');
  print('   tan(π/4): ${CalculatorExtensions.tan(3.14159 / 4)}');
  print('');
  
  // Конвертация углов
  print('4. Конвертация углов:');
  print('   180° в радианы: ${CalculatorExtensions.degreesToRadians(180)}');
  print('   π радиан в градусы: ${CalculatorExtensions.radiansToDegrees(3.14159)}');
  print('');
  
  // Геометрия
  print('5. Геометрия:');
  print('   Площадь круга с радиусом 5: ${CalculatorExtensions.circleArea(5)}');
  print('   Длина окружности с радиусом 3: ${CalculatorExtensions.circleCircumference(3)}');
  print('   Площадь прямоугольника 4x6: ${CalculatorExtensions.rectangleArea(4, 6)}');
  print('   Площадь треугольника 3-4-5: ${CalculatorExtensions.triangleArea(3, 4, 5)}');
  print('');
  
  // Статистика
  print('6. Статистика:');
  List<double> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  print('   Среднее чисел $numbers: ${CalculatorExtensions.average(numbers)}');
  print('   Медиана чисел $numbers: ${CalculatorExtensions.median(numbers)}');
  print('');
  
  // Теория чисел
  print('7. Теория чисел:');
  print('   НОД(48, 18): ${CalculatorExtensions.gcd(48, 18)}');
  print('   НОК(12, 18): ${CalculatorExtensions.lcm(12, 18)}');
  print('   Является ли 17 простым: ${CalculatorExtensions.isPrime(17)}');
  print('   Является ли 25 простым: ${CalculatorExtensions.isPrime(25)}');
  print('   Простые числа до 20: ${CalculatorExtensions.generatePrimes(20)}');
  print('');
  
  // Утилиты для работы с числами
  print('8. Утилиты для работы с числами:');
  print('   Форматирование 3.14159 до 2 знаков: ${NumberUtils.formatNumber(3.14159, 2)}');
  print('   Является ли 5.0 целым: ${NumberUtils.isInteger(5.0)}');
  print('   Округление 3.14159 до 3 знаков: ${NumberUtils.roundTo(3.14159, 3)}');
  print('   Число 7 в диапазоне 1-10: ${NumberUtils.isInRange(7, 1, 10)}');
  print('   Ограничение 15 диапазоном 1-10: ${NumberUtils.clamp(15, 1, 10)}');
  print('');
  
  // Примеры вычислений
  print('9. Примеры вычислений:');
  double a = 10;
  double b = 5;
  print('   a = $a, b = $b');
  print('   a² + b² = ${CalculatorExtensions.square(a) + CalculatorExtensions.square(b)}');
  print('   √(a² + b²) = ${CalculatorExtensions.squareRoot(CalculatorExtensions.square(a) + CalculatorExtensions.square(b))}');
  print('   Площадь круга с радиусом a: ${CalculatorExtensions.circleArea(a)}');
  print('   Периметр прямоугольника a×b: ${2 * (a + b)}');
  print('');
  
  print('=== Конец примеров ===');
}
