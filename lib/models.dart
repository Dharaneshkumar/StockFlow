import 'package:flutter/material.dart';

enum OrderStatus { pending, fulfilled }

class Product {
  final String id;
  final String name;
  final int maxStock;
  int currentStock;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.maxStock,
    this.currentStock = 0,
    required this.category,
  });
}

class Order {
  final String id;
  final Product product;
  final int quantity;
  final DateTime timestamp;
  final OrderStatus status;

  Order({
    required this.id,
    required this.product,
    required this.quantity,
    required this.timestamp,
    required this.status,
  });
}

class InventoryManager extends ChangeNotifier {
  final List<Product> _products = [
    Product(id: '1', name: 'Smartwatch Series 5', maxStock: 100, currentStock: 85, category: 'Electronics'),
    Product(id: '2', name: 'Wireless Headphones', maxStock: 50, currentStock: 42, category: 'Audio'),
    Product(id: '3', name: 'Mechanical Keyboard', maxStock: 30, currentStock: 8, category: 'Accessories'),
    Product(id: '4', name: '4K Mirrorless Camera', maxStock: 40, currentStock: 38, category: 'Photography'),
    Product(id: '5', name: 'Leather Laptop Sleeve', maxStock: 60, currentStock: 25, category: 'Protection'),
  ];

  final List<Order> _orders = [];

  List<Product> get products => _products;
  List<Order> get orders => _orders;

  int get totalStock => _products.fold(0, (sum, p) => sum + p.currentStock);
  int get fulfilledOrders => _orders.length;

  void placeOrder(Product product, int quantity) {
    if (product.currentStock >= quantity) {
      final order = Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        product: product,
        quantity: quantity,
        timestamp: DateTime.now(),
        status: OrderStatus.fulfilled,
      );

      final pIndex = _products.indexWhere((p) => p.id == product.id);
      if (pIndex != -1) {
        _products[pIndex].currentStock -= quantity;
      }

      _orders.insert(0, order);
      notifyListeners();
    }
  }

  void restock(Product product, int amount) {
    final pIndex = _products.indexWhere((p) => p.id == product.id);
    if (pIndex != -1) {
      final p = _products[pIndex];
      p.currentStock = (p.currentStock + amount).clamp(0, p.maxStock);
      notifyListeners();
    }
  }
}
