import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system, // Автоматическое переключение темы
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _operation = '';
  double _firstNumber = 0;
  bool _isNewNumber = true;
  bool _isNegative = false;
  bool _isCalculating = false;

  void _onNumberPressed(String number) {
    if (_isCalculating) return;
    
    HapticFeedback.lightImpact();
    setState(() {
      if (_isNewNumber) {
        _display = number;
        _isNewNumber = false;
        _isNegative = false;
      } else {
        if (_display == '0') {
          _display = number;
        } else {
          _display += number;
        }
      }
    });
  }

  void _onOperationPressed(String operation) {
    if (_isCalculating) return;
    
    HapticFeedback.mediumImpact();
    setState(() {
      try {
        _firstNumber = double.parse(_display);
        _operation = operation;
        _isNewNumber = true;
      } catch (e) {
        _display = 'Ошибка';
        _operation = '';
        _isNewNumber = true;
      }
    });
  }

  void _onEqualsPressed() async {
    if (_operation.isEmpty || _isCalculating) return;
    
    setState(() {
      _isCalculating = true;
    });
    
    // Небольшая задержка для лучшего UX
    await Future.delayed(const Duration(milliseconds: 100));
    
    HapticFeedback.heavyImpact();
    setState(() {
      try {
        double secondNumber = double.parse(_display);
        double result = 0;
        
        switch (_operation) {
          case '+':
            result = _firstNumber + secondNumber;
            break;
          case '-':
            result = _firstNumber - secondNumber;
            break;
          case '×':
            result = _firstNumber * secondNumber;
            break;
          case '÷':
            if (secondNumber != 0) {
              result = _firstNumber / secondNumber;
            } else {
              _display = 'Ошибка';
              _operation = '';
              _isNewNumber = true;
              _isCalculating = false;
              return;
            }
            break;
        }
        
        _display = result.toString();
        if (_display.endsWith('.0')) {
          _display = _display.substring(0, _display.length - 2);
        }
        _operation = '';
        _isNewNumber = true;
      } catch (e) {
        _display = 'Ошибка';
        _operation = '';
        _isNewNumber = true;
      } finally {
        _isCalculating = false;
      }
    });
  }

  void _onClearPressed() {
    HapticFeedback.mediumImpact();
    setState(() {
      _display = '0';
      _operation = '';
      _firstNumber = 0;
      _isNewNumber = true;
      _isNegative = false;
    });
  }

  void _onPlusMinusPressed() {
    HapticFeedback.lightImpact();
    setState(() {
      if (_display != '0') {
        if (_isNegative) {
          _display = _display.substring(1);
          _isNegative = false;
        } else {
          _display = '-$_display';
          _isNegative = true;
        }
      }
    });
  }

  void _onPercentagePressed() {
    HapticFeedback.lightImpact();
    setState(() {
      double number = double.parse(_display);
      double result = number / 100;
      _display = result.toString();
      if (_display.endsWith('.0')) {
        _display = _display.substring(0, _display.length - 2);
      }
      _isNewNumber = true;
    });
  }

  void _onDecimalPressed() {
    HapticFeedback.lightImpact();
    setState(() {
      if (_isNewNumber) {
        _display = '0.';
        _isNewNumber = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  Widget _buildButton(String text, {Color? color, VoidCallback? onPressed, bool isWide = false, double? buttonPadding, double? fontSize}) {
    return Flexible(
      flex: isWide ? 2 : 1,
      child: Padding(
        padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.005), // 0.5% от высоты экрана
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          child: GestureDetector(
            onLongPress: text == 'C' ? () {
              HapticFeedback.heavyImpact();
              // Длительное нажатие на C - полная очистка
              setState(() {
                _display = '0';
                _operation = '';
                _firstNumber = 0;
                _isNewNumber = true;
                _isNegative = false;
                _isCalculating = false;
              });
            } : null,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: color ?? Theme.of(context).colorScheme.surface,
                foregroundColor: color != null ? Colors.white : Theme.of(context).colorScheme.onSurface,
                padding: EdgeInsets.all(buttonPadding ?? MediaQuery.of(context).size.height * 0.015),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.02),
                ),
                elevation: 4,
                shadowColor: Colors.black.withOpacity(0.2),
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: fontSize ?? (text == '0' ? MediaQuery.of(context).size.height * 0.04 : MediaQuery.of(context).size.height * 0.035),
                  fontWeight: FontWeight.bold
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

            @override
          Widget build(BuildContext context) {
            final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
            final screenHeight = MediaQuery.of(context).size.height;
            final screenWidth = MediaQuery.of(context).size.width;

            // Полностью адаптивные размеры на основе размера экрана
            final displayPadding = screenHeight * 0.02; // 2% от высоты экрана
            final buttonPadding = screenHeight * 0.015; // 1.5% от высоты экрана
            final displayFontSize = screenHeight * 0.06; // 6% от высоты экрана
            final buttonFontSize = screenHeight * 0.035; // 3.5% от высоты экрана
            final spacing = screenHeight * 0.01; // 1% от высоты экрана
            final displaySpacing = screenHeight * 0.03; // 3% от высоты экрана
    
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
                    body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.02),
          child: Column(
            children: [
              // Display
              GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! > 0) {
                    // Свайп вправо - очистка
                    _onClearPressed();
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(displayPadding),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _operation.isNotEmpty ? '$_firstNumber $_operation' : '',
                        style: TextStyle(
                          fontSize: displayFontSize * 0.4, // 40% от размера основного дисплея
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                      SizedBox(height: displayPadding * 0.5),
                      Text(
                        _display,
                        style: TextStyle(
                          fontSize: displayFontSize,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (_isCalculating) ...[
                        SizedBox(height: displayPadding * 0.5),
                        SizedBox(
                          width: displayPadding * 1.5,
                          height: displayPadding * 1.5,
                          child: CircularProgressIndicator(
                            strokeWidth: displayPadding * 0.2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
                                    SizedBox(height: displaySpacing),
              
              // Buttons
              Expanded(
                child: Column(
                  children: [
                    // First row
                    Row(
                      children: [
                        _buildButton('C', 
                          color: Colors.red.shade400, 
                          onPressed: _onClearPressed,
                          buttonPadding: buttonPadding,
                          fontSize: buttonFontSize,
                        ),
                        _buildButton('±', onPressed: _onPlusMinusPressed, buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('%', onPressed: _onPercentagePressed, buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('÷', 
                          color: Colors.orange.shade400, 
                          onPressed: () => _onOperationPressed('÷'),
                          buttonPadding: buttonPadding,
                          fontSize: buttonFontSize,
                        ),
                      ],
                    ),
                    SizedBox(height: spacing),
                    
                    // Second row
                    Row(
                      children: [
                        _buildButton('7', onPressed: () => _onNumberPressed('7'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('8', onPressed: () => _onNumberPressed('8'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('9', onPressed: () => _onNumberPressed('9'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('×', 
                          color: Colors.orange.shade400, 
                          onPressed: () => _onOperationPressed('×'),
                          buttonPadding: buttonPadding,
                          fontSize: buttonFontSize,
                        ),
                      ],
                    ),
                    SizedBox(height: spacing),
                    
                    // Third row
                    Row(
                      children: [
                        _buildButton('4', onPressed: () => _onNumberPressed('4'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('5', onPressed: () => _onNumberPressed('5'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('6', onPressed: () => _onNumberPressed('6'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('-', 
                          color: Colors.orange.shade400, 
                          onPressed: () => _onOperationPressed('-'),
                          buttonPadding: buttonPadding,
                          fontSize: buttonFontSize,
                        ),
                      ],
                    ),
                    SizedBox(height: spacing),
                    
                    // Fourth row
                    Row(
                      children: [
                        _buildButton('1', onPressed: () => _onNumberPressed('1'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('2', onPressed: () => _onNumberPressed('2'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('3', onPressed: () => _onNumberPressed('3'), buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('+', 
                          color: Colors.orange.shade400, 
                          onPressed: () => _onOperationPressed('+'),
                          buttonPadding: buttonPadding,
                          fontSize: buttonFontSize,
                        ),
                      ],
                    ),
                    SizedBox(height: spacing),
                    
                    // Fifth row
                    Row(
                      children: [
                        _buildButton('0', onPressed: () => _onNumberPressed('0'), isWide: true, buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('.', onPressed: _onDecimalPressed, buttonPadding: buttonPadding, fontSize: buttonFontSize),
                        _buildButton('=', 
                          color: Colors.orange.shade400, 
                          onPressed: _onEqualsPressed,
                          buttonPadding: buttonPadding,
                          fontSize: buttonFontSize,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
