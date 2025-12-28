import 'package:flutter/material.dart';
import 'confirmation.dart';

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product;
  ProductDetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(product["image"], height: 200)),
            SizedBox(height: 20),
            Text(
              product["name"],
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Prix : ${product["price"]} DH",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Text(product["description"], style: TextStyle(fontSize: 16)),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ConfirmationPage()),
                  );
                },
                child: Text("Commander"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
