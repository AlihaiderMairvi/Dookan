import 'package:dokanapp/Models/ProductListingModel.dart';
import 'package:dokanapp/Provider/token.dart';
import 'package:dokanapp/Services/product.dart';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';

class ProductDetailsScreenView extends StatelessWidget {
  final Product product;

  const ProductDetailsScreenView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(product.name ?? "Product Details"),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Center(
              child: Image.network(
                product.image ?? '',
                height: 200,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(product.name ?? "No name",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(product.description ?? "No description"),
            const SizedBox(height: 10),
            Text("Price: ${product.price ?? 0}",
                style: TextStyle(fontSize: 18, color: Colors.green)),
          ],
        ));
  }
}
