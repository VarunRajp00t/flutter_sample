import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';

class CircularCategories extends StatelessWidget {

  final controller = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  Widget buildCircularCategory(String title, IconData icon, Color color) {
    return GestureDetector(
      onTap: () => controller.filterByCategory(title.toLowerCase()), // Category filter trigger
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color, size: 28),
            ),
            SizedBox(height: 8),
            Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 100,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          buildCircularCategory("Electronics", Icons.tv, Colors.orange),
          buildCircularCategory("Fashion", Icons.checkroom, Colors.blue),
          buildCircularCategory("Jewelry", Icons.diamond, Colors.purple),
          buildCircularCategory("Mobile", Icons.smartphone, Colors.green),
          buildCircularCategory("Home", Icons.home_repair_service, Colors.red),
        ],
      ),
    );
  }
}
