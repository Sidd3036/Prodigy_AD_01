import 'package:flutter/material.dart';
import 'screens/calculatorscreen.dart';

void main() {
  runApp(const GlassCalculator());
}

class GlassCalculator extends StatelessWidget {
  const GlassCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}
