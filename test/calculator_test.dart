import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/calculator.dart'; // Asegúrate de usar el nombre correcto del paquete

late Calculator calc;

void main() {
  setUp(() {
    calc = Calculator();
  });

  test('Suma dos números correctamente', () {
    expect(calc.add(2, 3), 5);
  });

  test('Resta dos números correctamente', () {
    expect(calc.subtract(5, 2), 3);
  });

  test('Multiplica dos números correctamente', () {
    expect(calc.multiply(4, 3), 12);
  });

  test('Divide dos números correctamente', () {
    expect(calc.divide(10, 2), 5.0);
  });

  test('Lanza error al dividir por cero', () {
    expect(() => calc.divide(5, 0), throwsArgumentError);
  });
}