import 'package:flutter_test/flutter_test.dart';         // Importa el paquete de pruebas de Flutter para usar test(), expect(), closeTo(), etc.
import 'package:calculadora/tax_calculator.dart';        // Importa la clase TaxCalculator desde el proyecto para poder probarla

void main() {                                            // Función principal donde se ejecutan las pruebas
  group('TaxCalculator', () {                            // Agrupa las pruebas relacionadas con la clase TaxCalculator
    final calculator = TaxCalculator();                  // Crea una instancia de la clase para acceder a su método calculateIGV()

    test('Calcula el IGV correctamente', () {            // Define una prueba que valida el cálculo correcto del IGV
      final prices = [100.0, 250.0, 50.0];               // Lista de precios usada como entrada para la prueba
      final result = calculator.calculateIGV(prices);    // Llama al método calculateIGV() y guarda el resultado
      expect(result, closeTo(72.0, 0.0001));             // Verifica que el resultado sea aproximadamente 72 (18 + 45 + 9)
    });
  });
}
