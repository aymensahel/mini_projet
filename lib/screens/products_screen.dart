import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../models/cart_item.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  final List<Map<String, String>> products = const [
    {
      'name': 'Whey Protein',
      'price': '250 FCFA',
      'image': 'assets/images/muscle.jpg',
    },
    {
      'name': 'Creatine',
      'price': '180 FCFA',
      'image': 'assets/images/muscle.jpg',
    },
    {
      'name': 'BCAA',
      'price': '300 FCFA',
      'image': 'assets/images/muscle.jpg',
    },
    {
      'name': 'Pre Workout',
      'price': '120 FCFA',
      'image': 'assets/images/muscle.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(
                      product['image']!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    product['name']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    product['price']!,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Cart().addItem(
                          CartItem(
                            name: product['name']!,
                            price: product['price']!,
                            image: product['image']!,
                          ),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${product['name']} ajouté au panier',
                            ),
                          ),
                        );
                      },
                      child: const Text('Ajouter au panier'),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}