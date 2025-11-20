import 'package:flutter/material.dart';
import 'taxcalculator.dart';

void main() {
  final calc = TaxCalculator();

  List<double> prices = [100.0, 250.0, 50.0];

  print("Subtotal: ${prices.reduce((a, b) => a + b)}");
  print("IGV (18%): ${calc.calculateIGV(prices)}");
  print("Total con IGV: ${calc.calculateTotalWithIGV(prices)}");
}
