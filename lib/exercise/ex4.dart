import 'package:flutter/material.dart';

void ex4() {
  runApp(ShopApp());
}

class ShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShopScreen(),
    );
  }
}

class ShopScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ HEADER
      appBar: AppBar(
        title: Text("Shop"),
        centerTitle: false,
        elevation: 0,
        leading: Icon(Icons.shopping_cart, color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00BFA5), Color(0xFF64FFDA)],
            ),
          ),
        ),
      ),

      // ✅ BACKGROUND
      backgroundColor: Color(0xFFF0F4F8),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ProductCard(
            imageUrl: 'https://cdn-icons-png.flaticon.com/512/2933/2933245.png',
            name: 'Wireless Speaker',
            subtitle: 'Bluetooth 5.0',
            price: 49.99,
            imageBgColor: Color(0xFFFFE0B2),
          ),
          SizedBox(height: 16),
          ProductCard(
            imageUrl: 'https://cdn-icons-png.flaticon.com/512/3659/3659784.png',
            name: 'Headphones Pro',
            subtitle: 'Noise Cancelling',
            price: 89.99,
            imageBgColor: Color(0xFFE8F5E9),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String subtitle;
  final double price;
  final Color imageBgColor;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imageBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ PRODUCT IMAGE
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              width: double.infinity,
              height: 160,
              color: imageBgColor,
              child: Image.network(
                imageUrl,
                height: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
              ),
            ),
          ),

          // ✅ NAME & PRICE
          Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                buildPrice(),
              ],
            ),
          ),

          // ✅ ADD TO CART BUTTON
          Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.shopping_cart, size: 18),
                label: Text("Add to Cart"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00BFA5),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPrice() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '\$${price.toInt()}',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00897B),
            ),
          ),
          TextSpan(
            text: '.${((price * 100) % 100).toInt().toString().padLeft(2, '0')}',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00897B),
            ),
          ),
        ],
      ),
    );
  }
}