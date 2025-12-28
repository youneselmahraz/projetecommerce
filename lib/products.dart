import 'package:flutter/material.dart';
import 'product_detail.dart';

class ProductListPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Chaussures Nike",
      "price": 799,
      "image":
          "https://static.nike.com/a/images/w_1920,c_limit/fc6cd99f-132d-453d-8a34-96889bc3bdd4/l-histoire-de-la-air-max%C2%A097.jpg",
      "description": "Chaussures de sport confortables.",
    },
    {
      "name": "Montre Apple Watch",
      "price": 3200,
      "image":
          "https://fullpix.ma/wp-content/uploads/2024/07/apple-watch-ultra-2-49mm-titanium-case.png",
      "description": "Montre intelligente dernière génération.",
    },
    {
      "name": "Smartphone Samsung",
      "price": 5600,
      "image":
          "https://electrosalam.ma/cdn/shop/files/10-2025-04-06T130315.747.png?v=1743941089&width=2048",
      "description": "Téléphone performant avec excellent appareil photo.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste des produits")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.network(product["image"]),
            title: Text(product["name"]),
            subtitle: Text("${product["price"]} DH"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
