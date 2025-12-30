import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:my_project2/controllers/cart_controller.dart';

import '../orderscreen/checkout_screen.dart';

class CartList extends StatelessWidget {
  final controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart items"),
      ),
      // Pura body Obx mein hona chahiye taaki total aur list dono update ho sakein
      body: Obx(() {
        // Agar cart khali hai toh message dikhao
        if (controller.products.isEmpty) {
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
                  "Cart is Empty!",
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

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                // Map ki keys ko list mein convert karke length li
                itemCount: controller.products.keys.length,
                itemBuilder: (context, index) {
                  // Index se product nikalne ke liye keys.elementAt use karein
                  var item = controller.products.keys.elementAt(index);

                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      leading: Image.network(item.image ?? "",
                          fit: BoxFit.contain, width: 50),
                      title: Text(item.title ?? "", maxLines: 1),
                      subtitle: Text("\$${item.price}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove_circle_outline),
                            onPressed: () => controller.removeProduct(item),
                          ),
                          // Yahan Obx ki zaroorat nahi kyunki parent Obx mein hai
                          Text("${controller.products[item]}"),
                          IconButton(
                            icon: Icon(Icons.add_circle_outline),
                            onPressed: () => controller.addProduct(item),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: EdgeInsets.all(20),
              color: Colors.grey[200],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total:",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("\$${controller.total}",
                      style: TextStyle(fontSize: 20,
                          color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, // Amazon style
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                // YAHAN CHANGE KIYA HAI
                if (controller.products.isNotEmpty) {
                  // Ab clearCart yahan nahi hoga, Checkout ke baad hoga
                  Get.to(() => CheckoutScreen());
                } else {
                  Get.snackbar("Empty Cart", "Add some items first!");
                }
              },
              child: Text("Place Order", style: TextStyle(color: Colors.white)),
            )
          ],
        );
      }),
    );
  }
}