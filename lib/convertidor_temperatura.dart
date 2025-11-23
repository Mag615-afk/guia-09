class TemperatureConverter {          // Declaración de la clase que contendrá las funciones de conversión

  double celsiusToFahrenheit(double celsius) {   // Función que recibe un valor en Celsius
    return (celsius * 9 / 5) + 32;               // Aplica la fórmula de conversión a Fahrenheit y retorna el resultado
  }

  double fahrenheitToCelsius(double fahrenheit) { // Función que recibe un valor en Fahrenheit
    return (fahrenheit - 32) * 5 / 9;             // Aplica la fórmula de conversión a Celsius y retorna el resultado
  }
}
