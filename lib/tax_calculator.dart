class TaxCalculator {                      // Declaración de la clase encargada de calcular el IGV

  static const double igv = 0.18;          // Constante estática con el valor del IGV (18%)

  double calculateIGV(List<double> prices) { // Método que recibe una lista de precios
    double total = 0;                       // Variable acumuladora donde se sumará el IGV total

    for (var price in prices) {             // Recorre cada precio dentro de la lista
      total += price * igv;                 // Calcula el IGV de cada precio y lo acumula en 'total'
    }

    return total;                           // Retorna el IGV total calculado
  }
}
