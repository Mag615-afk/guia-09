import 'package:flutter_test/flutter_test.dart';             // Importa el paquete de pruebas de Flutter para usar test(), group(), expect(), etc.
import 'package:calculadora/convertidor_temperatura.dart';   // Importa la clase TemperatureConverter desde tu proyecto

void main() {                                                // Función principal donde se ejecutan todas las pruebas
  group('TemperatureConverter', () {                         // Agrupa las pruebas relacionadas con la clase TemperatureConverter
    final converter = TemperatureConverter();                // Crea una instancia de la clase para usar sus métodos en las pruebas

    test('Convierte Celsius a Fahrenheit', () {              // Define una prueba que verifica la conversión de Celsius a Fahrenheit
      final result = converter.celsiusToFahrenheit(0);       // Llama a la función con el valor 0°C y guarda el resultado
      expect(result, 32);                                    // Verifica que el resultado sea exactamente 32°F
    });

    test('Convierte Fahrenheit a Celsius', () {              // Define una prueba que verifica la conversión de Fahrenheit a Celsius
      final result = converter.fahrenheitToCelsius(32);      // Llama a la función con el valor 32°F y guarda el resultado
      expect(result, 0);                                     // Verifica que el resultado sea exactamente 0°C
    });
  });
}
