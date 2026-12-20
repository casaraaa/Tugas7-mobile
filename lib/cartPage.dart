import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas7/cart_model.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Anda')),
      body: cart.isEmpty
          ? const Center(child: Text('Keranjang Kosong'))
          : ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: cart.count,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final product = cart.items[i];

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
                                errorBuilder: (_, __, ___) => const Icon(Icons.shopping_bag),
                              )
                            : Image.asset(
                                product.image,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(Icons.shopping_bag),
                              ),
                      ),
                    ),
                    title: Text(product.name),
                    subtitle: Text(product.description),
                    trailing: TextButton.icon(
                      onPressed: () => cart.remove(product),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Hapus'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
