import 'package:flutter/material.dart';
import '../models/item.dart'; // Mengimpor model Item

class ItemPage extends StatelessWidget {
  final Item item;

  const ItemPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Item Detail")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: item.name,
              child: Image.asset(
                item.image,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20),
            Text(
              item.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text('Price: ${item.price}', style: TextStyle(fontSize: 18)),
            Text('Stock: ${item.stock}', style: TextStyle(fontSize: 18)),
            Text('Rating: ${item.rating}', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
