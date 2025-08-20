import 'dart:math' as math;

/// Расширения для калькулятора с дополнительными математическими функциями
class CalculatorExtensions {
  
  /// Вычисляет квадратный корень числа
  static double squareRoot(double number) {
    if (number < 0) {
      throw ArgumentError('Нельзя извлечь квадратный корень из отрицательного числа');
    }
    return math.sqrt(number);
  }
  
  /// Вычисляет квадрат числа
  static double square(double number) {
    return number * number;
  }
  
  /// Вычисляет куб числа
  static double cube(double number) {
    return number * number * number;
  }
  
  /// Вычисляет факториал числа
  static int factorial(int number) {
    if (number < 0) {
      throw ArgumentError('Факториал не определен для отрицательных чисел');
    }
    if (number == 0 || number == 1) {
      return 1;
    }
    int result = 1;
    for (int i = 2; i <= number; i++) {
      result *= i;
    }
    return result;
  }
  
  /// Вычисляет процент от числа
  static double percentage(double number, double percent) {
    return (number * percent) / 100;
  }
  
  /// Вычисляет обратное число (1/x)
  static double reciprocal(double number) {
    if (number == 0) {
      throw ArgumentError('Деление на ноль невозможно');
    }
    return 1 / number;
  }
  
  /// Вычисляет модуль числа
  static double absolute(double number) {
    return number.abs();
  }
  
  /// Вычисляет логарифм по основанию 10
  static double log10(double number) {
    if (number <= 0) {
      throw ArgumentError('Логарифм не определен для неположительных чисел');
    }
    return math.log(number) / math.ln10;
  }
  
  /// Вычисляет натуральный логарифм
  static double ln(double number) {
    if (number <= 0) {
      throw ArgumentError('Логарифм не определен для неположительных чисел');
    }
    return math.log(number);
  }
  
  /// Вычисляет синус угла (в радианах)
  static double sin(double angle) {
    return math.sin(angle);
  }
  
  /// Вычисляет косинус угла (в радианах)
  static double cos(double angle) {
    return math.cos(angle);
  }
  
  /// Вычисляет тангенс угла (в радианах)
  static double tan(double angle) {
    return math.tan(angle);
  }
  
  /// Конвертирует градусы в радианы
  static double degreesToRadians(double degrees) {
    return degrees * math.pi / 180;
  }
  
  /// Конвертирует радианы в градусы
  static double radiansToDegrees(double radians) {
    return radians * 180 / math.pi;
  }
  
  /// Вычисляет площадь круга
  static double circleArea(double radius) {
    if (radius < 0) {
      throw ArgumentError('Радиус не может быть отрицательным');
    }
    return math.pi * radius * radius;
  }
  
  /// Вычисляет длину окружности
  static double circleCircumference(double radius) {
    if (radius < 0) {
      throw ArgumentError('Радиус не может быть отрицательным');
    }
    return 2 * math.pi * radius;
  }
  
  /// Вычисляет площадь прямоугольника
  static double rectangleArea(double width, double height) {
    if (width < 0 || height < 0) {
      throw ArgumentError('Размеры не могут быть отрицательными');
    }
    return width * height;
  }
  
  /// Вычисляет площадь треугольника по формуле Герона
  static double triangleArea(double a, double b, double c) {
    if (a < 0 || b < 0 || c < 0) {
      throw ArgumentError('Стороны треугольника не могут быть отрицательными');
    }
    if (a + b <= c || a + c <= b || b + c <= a) {
      throw ArgumentError('Треугольник с такими сторонами не существует');
    }
    double s = (a + b + c) / 2;
    return math.sqrt(s * (s - a) * (s - b) * (s - c));
  }
  
  /// Вычисляет среднее арифметическое списка чисел
  static double average(List<double> numbers) {
    if (numbers.isEmpty) {
      throw ArgumentError('Список чисел не может быть пустым');
    }
    double sum = numbers.reduce((a, b) => a + b);
    return sum / numbers.length;
  }
  
  /// Вычисляет медиану списка чисел
  static double median(List<double> numbers) {
    if (numbers.isEmpty) {
      throw ArgumentError('Список чисел не может быть пустым');
    }
    numbers.sort();
    int length = numbers.length;
    if (length % 2 == 0) {
      return (numbers[length ~/ 2 - 1] + numbers[length ~/ 2]) / 2;
    } else {
      return numbers[length ~/ 2];
    }
  }
  
  /// Вычисляет наибольший общий делитель двух чисел
  static int gcd(int a, int b) {
    a = a.abs();
    b = b.abs();
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }
  
  /// Вычисляет наименьшее общее кратное двух чисел
  static int lcm(int a, int b) {
    if (a == 0 || b == 0) {
      return 0;
    }
    return (a * b).abs() ~/ gcd(a, b);
  }
  
  /// Проверяет, является ли число простым
  static bool isPrime(int number) {
    if (number < 2) return false;
    if (number == 2) return true;
    if (number % 2 == 0) return false;
    
    for (int i = 3; i * i <= number; i += 2) {
      if (number % i == 0) return false;
    }
    return true;
  }
  
  /// Генерирует список простых чисел до заданного предела
  static List<int> generatePrimes(int limit) {
    if (limit < 2) return [];
    
    List<bool> isPrime = List.filled(limit + 1, true);
    isPrime[0] = isPrime[1] = false;
    
    for (int i = 2; i * i <= limit; i++) {
      if (isPrime[i]) {
        for (int j = i * i; j <= limit; j += i) {
          isPrime[j] = false;
        }
      }
    }
    
    List<int> primes = [];
    for (int i = 2; i <= limit; i++) {
      if (isPrime[i]) {
        primes.add(i);
      }
    }
    
    return primes;
  }
}

/// Утилиты для работы с числами
class NumberUtils {
  
  /// Форматирует число с заданным количеством знаков после запятой
  static String formatNumber(double number, int decimalPlaces) {
    return number.toStringAsFixed(decimalPlaces);
  }
  
  /// Проверяет, является ли число целым
  static bool isInteger(double number) {
    return number == number.toInt();
  }
  
  /// Округляет число до заданного количества знаков после запятой
  static double roundTo(double number, int decimalPlaces) {
    double factor = math.pow(10, decimalPlaces).toDouble();
    return (number * factor).round() / factor;
  }
  
  /// Проверяет, находится ли число в заданном диапазоне
  static bool isInRange(double number, double min, double max) {
    return number >= min && number <= max;
  }
  
  /// Ограничивает число заданным диапазоном
  static double clamp(double number, double min, double max) {
    if (number < min) return min;
    if (number > max) return max;
    return number;
  }
}
