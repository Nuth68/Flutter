import 'package:flutter/material.dart';

class ItemDetailScreen extends StatelessWidget {
  final String id;
  const ItemDetailScreen({super.key, required this.id});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(id)),
    body: Center(child: Text("Product ID: $id", style: const TextStyle(fontSize: 24))),
  );
}