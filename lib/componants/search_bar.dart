import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';

class SearchBaar extends StatelessWidget {

  final controller = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(15.0),
      child: TextField(
        onChanged: (value) => controller.searchProduct(value),
        decoration: InputDecoration(
          hintText: "Search on ProShop...",
          prefixIcon: Icon(Icons.search, color: Colors.orange),
          filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        ),
      ),
    );
  }
}
