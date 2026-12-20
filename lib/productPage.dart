import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas7/cartPage.dart';
import 'package:tugas7/cart_model.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toko Elektronik'),
        actions: const [_CartButton(), SizedBox(width: 12)],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: catalog.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final product = catalog[i];

          return Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 56,
                  height: 56,
                  child: product.image.startsWith('http')
                      ? Image.network(
                          product.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(Icons.devices_other),
                        )
                      : Image.asset(
                          product.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(Icons.devices_other),
                        ),
                ),
              ),
              title: Text(product.name),
              subtitle: Text(product.description),
              trailing: IconButton.filledTonal(
                tooltip: 'Tambah ke keranjang',
                icon: const Icon(Icons.add_shopping_cart),
                onPressed: () => context.read<CartModel>().add(product),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton();

  @override
  Widget build(BuildContext context) {
    final count = context.select<CartModel, int>((cart) => cart.count);

    return Badge(
      label: Text('$count'),
      isLabelVisible: count > 0,
      child: IconButton(
        icon: const Icon(Icons.shopping_cart, color: Colors.white),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const CartPage()),
        ),
      ),
    );
  }
}
