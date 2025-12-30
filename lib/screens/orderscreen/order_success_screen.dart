import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:my_project2/controllers/cart_controller.dart';
import '../productscreens/product_list.dart';

class OrderSuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success Animation
              Lottie.network(
                'https://lottie.host/82548483-0985-48b2-9d33-4f932e67f08b/1R6G1w738e.json',
                height: 200,
                repeat: false,
                // Agar link fail ho jaye toh ye icon dikhayega:
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.check_circle, size: 100, color: Colors.green);
                },
              ),
              SizedBox(height: 20),
              Text("Order Placed Successfully!",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
              SizedBox(height: 10),
              Text("Your items are on the way. Thank you for shopping with ProShop!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600])),
              SizedBox(height: 40),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                onPressed: () {
                  cartController.clearCart();
                  Get.offAll(() => ProductList()); //previous all pages all clear
                },
                child: Text("Continue Shopping", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}