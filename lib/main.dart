import 'package:flutter/material.dart';           // Importa Flutter para construir la interfaz
import 'carrito.dart';                               // Importa la clase del carrito
import 'tax_calculator.dart';                     // Importa la clase del cálculo del IGV
import 'convertidor_temperatura.dart';              // Importa la clase del conversor de temperatura
import 'calculator.dart';                         // Importa tu clase Calculator original

void main() {
  runApp(MyApp());                                // Inicia la aplicación
}

class MyApp extends StatelessWidget {

  // Instancias de tus clases
  final Cart cart = Cart();                       // Instancia del carrito
  final TaxCalculator tax = TaxCalculator();      // Instancia del cálculo de IGV
  final TemperatureConverter temp = TemperatureConverter(); // Instancia del conversor de temperatura
  final Calculator calc = Calculator();           // Instancia de tu clase Calculator original

  @override
  Widget build(BuildContext context) {

    // -----------------------------
    //   Ejecución de tus clases
    // -----------------------------

    // Uso de Calculator (tu ejemplo original)
    int sumResult = calc.add(2, 3);               // Calcula 2 + 3

    // Carrito de compras
    cart.addProduct("Manzana");
    cart.addProduct("Banana");
    int cartCount = cart.getItemCount();          // Cuenta productos

    // Cálculo del IGV
    double igv = tax.calculateIGV([100.0, 50.0]); // Calcula IGV de una lista

    // Conversión de temperatura
    double fahrenheit = temp.celsiusToFahrenheit(0);  // Convierte 0°C → Fahrenheit

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Demo Flutter + Unit Tests')),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // -----------------------
              // Sección Calculator
              // -----------------------
              Text("Calculator (Ejercicio original):", style: TextStyle(fontSize: 18)),
              Text("2 + 3 = $sumResult"),

              SizedBox(height: 25),

              // -----------------------
              // Carrito
              // -----------------------
              Text("Carrito de compras:", style: TextStyle(fontSize: 18)),
              Text("Productos agregados: $cartCount"),

              SizedBox(height: 25),

              // -----------------------
              // IGV
              // -----------------------
              Text("Cálculo de IGV:", style: TextStyle(fontSize: 18)),
              Text("IGV de [100, 50] = $igv"),

              SizedBox(height: 25),

              // -----------------------
              // Conversión temperatura
              // -----------------------
              Text("Conversión de temperatura:", style: TextStyle(fontSize: 18)),
              Text("0°C en Fahrenheit = $fahrenheit"),
            ],
          ),
        ),
      ),
    );
  }
}
