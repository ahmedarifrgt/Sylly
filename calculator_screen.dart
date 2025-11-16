import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  static const routeName = '/calculator';
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _previousValue = '';
  String _operation = '';
  bool _shouldResetDisplay = false;

  void _onNumberPressed(String number) {
    setState(() {
      if (_shouldResetDisplay) {
        _display = number;
        _shouldResetDisplay = false;
      } else {
        if (_display == '0') {
          _display = number;
        } else {
          _display += number;
        }
      }
    });
  }

  void _onDecimalPressed() {
    setState(() {
      if (_shouldResetDisplay) {
        _display = '0.';
        _shouldResetDisplay = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  void _onOperationPressed(String operation) {
    setState(() {
      _previousValue = _display;
      _operation = operation;
      _shouldResetDisplay = true;
    });
  }

  void _onEquals() {
    if (_previousValue.isEmpty || _operation.isEmpty) return;

    try {
      double prev = double.parse(_previousValue);
      double current = double.parse(_display);
      double result = 0;

      switch (_operation) {
        case '+':
          result = prev + current;
          break;
        case '-':
          result = prev - current;
          break;
        case '×':
          result = prev * current;
          break;
        case '÷':
          if (current != 0) {
            result = prev / current;
          } else {
            _display = 'Error';
            _previousValue = '';
            _operation = '';
            return;
          }
          break;
        case '%':
          result = prev % current;
          break;
      }

      setState(() {
        _display = result.toString();
        if (_display.endsWith('.0')) {
          _display = _display.replaceAll('.0', '');
        }
        _previousValue = '';
        _operation = '';
        _shouldResetDisplay = true;
      });
    } catch (e) {
      setState(() {
        _display = 'Error';
      });
    }
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _previousValue = '';
      _operation = '';
      _shouldResetDisplay = false;
    });
  }

  void _onBackspace() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
    });
  }

  Widget _buildButton(
    String label,
    VoidCallback onPressed, {
    Color? backgroundColor,
    Color? textColor,
    double? fontSize,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            backgroundColor ?? Theme.of(context).colorScheme.surface,
        foregroundColor: textColor ?? Theme.of(context).colorScheme.onSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: fontSize ?? 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final errorColor = Theme.of(context).colorScheme.error;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.05),
              Theme.of(context).colorScheme.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (_operation.isNotEmpty && _previousValue.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          '$_previousValue $_operation',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onBackground
                                        .withOpacity(0.6),
                                  ),
                        ),
                      ),
                    SelectableText(
                      _display,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
              ),
            ),
            // Buttons
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.all(16),
                child: GridView.count(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    // Row 1
                    _buildButton(
                      'AC',
                      _onClear,
                      backgroundColor: errorColor.withOpacity(0.2),
                      textColor: errorColor,
                      fontSize: 18,
                    ),
                    _buildButton(
                      '⌫',
                      _onBackspace,
                      backgroundColor: primaryColor.withOpacity(0.2),
                      textColor: primaryColor,
                      fontSize: 18,
                    ),
                    _buildButton(
                      '%',
                      () => _onOperationPressed('%'),
                      backgroundColor: primaryColor.withOpacity(0.2),
                      textColor: primaryColor,
                    ),
                    _buildButton(
                      '÷',
                      () => _onOperationPressed('÷'),
                      backgroundColor: primaryColor.withOpacity(0.2),
                      textColor: primaryColor,
                      fontSize: 24,
                    ),
                    // Row 2
                    _buildButton('7', () => _onNumberPressed('7')),
                    _buildButton('8', () => _onNumberPressed('8')),
                    _buildButton('9', () => _onNumberPressed('9')),
                    _buildButton(
                      '×',
                      () => _onOperationPressed('×'),
                      backgroundColor: primaryColor.withOpacity(0.2),
                      textColor: primaryColor,
                      fontSize: 24,
                    ),
                    // Row 3
                    _buildButton('4', () => _onNumberPressed('4')),
                    _buildButton('5', () => _onNumberPressed('5')),
                    _buildButton('6', () => _onNumberPressed('6')),
                    _buildButton(
                      '-',
                      () => _onOperationPressed('-'),
                      backgroundColor: primaryColor.withOpacity(0.2),
                      textColor: primaryColor,
                      fontSize: 28,
                    ),
                    // Row 4
                    _buildButton('1', () => _onNumberPressed('1')),
                    _buildButton('2', () => _onNumberPressed('2')),
                    _buildButton('3', () => _onNumberPressed('3')),
                    _buildButton(
                      '+',
                      () => _onOperationPressed('+'),
                      backgroundColor: primaryColor.withOpacity(0.2),
                      textColor: primaryColor,
                      fontSize: 28,
                    ),
                    // Row 5
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25,
                      child: _buildButton(
                        '0',
                        () => _onNumberPressed('0'),
                      ),
                    ),
                    _buildButton('.', _onDecimalPressed),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25 * 2 + 12,
                      child: _buildButton(
                        '=',
                        _onEquals,
                        backgroundColor: primaryColor,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
