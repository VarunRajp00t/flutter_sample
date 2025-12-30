import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../controllers/product_controller.dart';


class WishlistScreen extends StatelessWidget {
  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Wishlist")),
      body: Obx(() {
        if (controller.wishlist.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // MST Animation
                Lottie.network(
                  'https://assets5.lottiefiles.com/packages/lf20_V9t630.json',
                  height: 250,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.grey);
                  },
                ),
                SizedBox(height: 20),
                Text(
                  "WishList is Empty!",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () => Get.back(),
                  child: Text("Shopping Now", style: TextStyle(color: Colors.white)),
                )
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.wishlist.length,
          itemBuilder: (context, index) {
            var product = controller.wishlist[index];
            return ListTile(
              leading: Image.network(product.image!, width: 50),
              title: Text(product.title!),
              subtitle: Text("\$${product.price}"),
              trailing: IconButton(
                icon: Icon(Icons.favorite, color: Colors.red),
                onPressed: () => controller.toggleWishlist(product),
              ),
            );
          },
        );
      }),
    );
  }
}