import 'package:flutter/foundation.dart';

class Product {
  const Product({
    required this.name,
    required this.description,
    required this.image,
  });

  final String name;
  final String description;
  final String image;

  @override
  bool operator ==(Object other) =>
      other is Product &&
      other.name == name &&
      other.description == description;

  @override
  int get hashCode => Object.hash(name, description);
}

const List<Product> catalog = [
  Product(
    name: 'Monitor',
    description: 'Perangkat untuk Menampilkan Gambar',
    image: r'https://i.ebayimg.com/00/s/NDUyWDUwMA==/z/CygAAOSw-4BXYXvM/$_32.JPG',
  ),
  Product(
    name: 'Keyboard Mekanik',
    description: 'Keyboard compact dengan lampu latar biru',
    image: 'assets/images/keyboard_mekanik.webp',
  ),
  Product(
    name: 'Mouse',
    description: 'Untuk mempermudah main valo',
    image: 'https://m.media-amazon.com/images/I/61agI90cKJL._AC_SL1500_.jpg',
  ),
];

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);
  int get count => _items.length;
  bool get isEmpty => _items.isEmpty;

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void remove(Product product) {
    if (_items.remove(product)) notifyListeners();
  }
}
