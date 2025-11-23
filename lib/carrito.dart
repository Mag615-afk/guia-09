class Cart {                                // Declaración de la clase Cart, encargada de manejar un carrito de productos

  final List<String> _products = [];         // Lista privada que almacena los productos del carrito

  void addProduct(String product) {          // Método que recibe un producto para agregarlo al carrito
    _products.add(product);                  // Agrega el producto a la lista interna _products
  }

  void removeProduct(String product) {       // Método que recibe un producto para eliminarlo del carrito
    _products.remove(product);               // Elimina el producto indicado de la lista interna _products
  }

  int getItemCount() {                       // Método que devuelve la cantidad total de productos en el carrito
    return _products.length;                 // Retorna el tamaño actual de la lista _products
  }
}
