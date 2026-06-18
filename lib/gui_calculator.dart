import 'package:flutter/material.dart';

import 'calculator_logic.dart';

class GUICalculator extends StatefulWidget {
  const GUICalculator({super.key});

  @override
  State<GUICalculator> createState() => _GUICalculatorState();
}

class _GUICalculatorState extends State<GUICalculator> {
  final CalculatorLogic _calculator = CalculatorLogic();

  void _onButtonPressed(String value) {
    setState(() {
      _calculator.input(value);
    });
  }

  Widget _buildButton(String label,
      {Color? color, Color? textColor, int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? const Color(0xFF2D2D2D),
            foregroundColor: textColor ?? Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1C),
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: const Color(0xFF2D2D2D),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _calculator.display,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 24,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Text(
                  _calculator.result != _calculator.display
                      ? _calculator.result
                      : '',
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          const Divider(color: Colors.white24),

          // Buttons
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // Row 1
                  Row(
                    children: [
                      _buildButton('C', color: Colors.red.shade700),
                      _buildButton('DEL', color: Colors.orange.shade800),
                      _buildButton('%', color: Colors.grey.shade800),
                      _buildButton('/', color: Colors.orange.shade700),
                    ],
                  ),
                  // Row 2
                  Row(
                    children: [
                      _buildButton('7'),
                      _buildButton('8'),
                      _buildButton('9'),
                      _buildButton('*', color: Colors.orange.shade700),
                    ],
                  ),
                  // Row 3
                  Row(
                    children: [
                      _buildButton('4'),
                      _buildButton('5'),
                      _buildButton('6'),
                      _buildButton('-', color: Colors.orange.shade700),
                    ],
                  ),
                  // Row 4
                  Row(
                    children: [
                      _buildButton('1'),
                      _buildButton('2'),
                      _buildButton('3'),
                      _buildButton('+', color: Colors.orange.shade700),
                    ],
                  ),
                  // Row 5
                  Row(
                    children: [
                      _buildButton('+/-', color: Colors.grey.shade800),
                      _buildButton('0'),
                      _buildButton('.'),
                      _buildButton('=', color: Colors.blue.shade700),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}