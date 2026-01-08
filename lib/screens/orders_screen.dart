import 'package:flutter/material.dart';
import '../models/cart.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Cart();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes commandes')),
      body: cart.isEmpty
          ? const Center(
              child: Text(
                'Aucune commande pour le moment',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 90),
              children: [
                Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: const Icon(
                      Icons.shopping_bag,
                      size: 32,
                    ),
                    title: const Text(
                      'Commande #001',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${cart.totalItems} produits • ${cart.totalPrice.toStringAsFixed(0)} FCFA\nDate : ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                    ),
                    trailing: const Text(
                      'En cours',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    isThreeLine: true,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: () {
            cart.clear();

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Commande validéee avec succès !'),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
          ),
          child: const Text(
            'Passer la commande',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
