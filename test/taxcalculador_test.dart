import 'package:flutter_test/flutter_test.dart';
import 'package:validacion_de_impuestos/taxcalculator.dart';

void main() {
  late TaxCalculator calculator;

  setUp(() {
    calculator = TaxCalculator();
  });

  test('calcula correctamente el IGV del 18%', () {
    List<double> prices = [100.0, 250.0, 50.0]; // subtotal = 400
    expect(calculator.calculateIGV(prices), 72.0); // 400 * 0.18
  });

  test('calcula correctamente el total con IGV incluido', () {
    List<double> prices = [100.0, 250.0, 50.0]; // subtotal = 400
    expect(calculator.calculateTotalWithIGV(prices), 472.0); // 400 + 72
  });

  test('retorna IGV = 0 cuando la lista está vacía', () {
    expect(calculator.calculateIGV([]), 0.0);
  });

  test('retorna total = 0 cuando la lista está vacía', () {
    expect(calculator.calculateTotalWithIGV([]), 0.0);
  });
}
