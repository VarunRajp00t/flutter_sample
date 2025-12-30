import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';
import '../screens/cartscreens/cart_list.dart';
import '../screens/cartscreens/wishlist_screen.dart';

class AppBarIcon extends StatelessWidget {
  final controller = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          children: [
            IconButton(
              icon: Icon(Icons.favorite_border),
              onPressed: () => Get.to(() => WishlistScreen()), // Naya page
            ),
            Obx(() => controller.wishlist.isEmpty
                ? SizedBox()
                : Positioned(
              right: 8, top: 8,
              child: CircleAvatar(
                radius: 8, backgroundColor: Colors.red,
                child: Text("${controller.wishlist.length}", style: TextStyle(fontSize: 10, color: Colors.white)),
              ),
            )),
          ],
        ),
        Stack(
          children: [
            IconButton(
              icon: Icon(Icons.shopping_cart_outlined),
              onPressed: () => Get.to(() => CartList()),
            ),
            Obx(() => cartController.products.isEmpty
                ? SizedBox()
                : Positioned(
              right: 8, top: 8,
              child: CircleAvatar(
                radius: 8, backgroundColor: Colors.orange,
                child: Text("${cartController.products.length}", style: TextStyle(fontSize: 10, color: Colors.white)),
              ),
            )),
          ],
        ),
        IconButton(
          icon: Icon(Icons.brightness_4),
          onPressed: () {
            Get.isDarkMode
                ? Get.changeTheme(ThemeData.light())
                : Get.changeTheme(ThemeData.dark());
          },
        )
      ],
    );
  }
}
