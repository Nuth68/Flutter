import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/ui_state.dart';
import 'checkout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> openCheckout(BuildContext context) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CheckoutScreen()),
    );

    if (!context.mounted) return;

    if (result == 'success') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order Placed Successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget buildCatalogBody(UiState state, List<String> products) {
    switch (state) {
      case UiState.loading:
        return const Center(child: CircularProgressIndicator());
      case UiState.data:
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final name = products[index];
            return GestureDetector(
              onTap: () => context.push('/home/item/$name'),
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Image.network(
                        'https://picsum.photos/seed/$name/400',
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('\$${(index + 1) * 99}.00', style: const TextStyle(color: Colors.indigo)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      default:
        return const Center(child: Text("Empty"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Digital Market"),
        actions: [
          IconButton(icon: const Icon(Icons.person_outline), onPressed: () => context.push('/profile')),
        ],
      ),
      body: buildCatalogBody(UiState.data, ['Monitor', 'Keyboard', 'Mouse', 'Desk']),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => openCheckout(context),
        label: const Text("Checkout"),
        icon: const Icon(Icons.shopping_basket),
      ),
    );
  }
}