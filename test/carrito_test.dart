import 'package:flutter_test/flutter_test.dart';     // Importa el paquete de pruebas de Flutter para usar test(), group(), expect(), etc.
import 'package:calculadora/carrito.dart';           // Importa la clase Cart desde tu proyecto para poder probarla

void main() {                                        // Función principal donde se ejecutan todas las pruebas
  group('Cart', () {                                 // Agrupa las pruebas relacionadas con la clase Cart
    final cart = Cart();                             // Crea una instancia de Cart para usar sus métodos dentro de los tests

    test('Añadir productos', () {                    // Define una prueba que valida que se agreguen productos correctamente
      cart.addProduct('Manzana');                    // Agrega el producto "Manzana" al carrito
      cart.addProduct('Banana');                     // Agrega el producto "Banana" al carrito
      expect(cart.getItemCount(), 2);                // Verifica que el total de productos en el carrito sea 2
    });

    test('Eliminar producto', () {                   // Define una prueba para validar el funcionamiento de eliminar productos
      cart.addProduct('Leche');                      // Agrega el producto "Leche" al carrito
      cart.removeProduct('Leche');                   // Elimina el producto "Leche" del carrito
      expect(cart.getItemCount(), 2);                // Verifica que sigan quedando los 2 productos agregados en el test anterior
    });
  });
}
