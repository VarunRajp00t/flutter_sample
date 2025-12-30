import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_project2/controllers/cart_controller.dart';

import '../../models/product.dart';

class ProductDetailsScreen extends StatelessWidget {
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    final Product product = Get.arguments;
    return Scaffold(
      appBar: AppBar(
        title: Text("App details"),
      ),

      body:
      Column(
        children: [
          Stack(
            children: [

              Container(
                height: 300,
                width: double.infinity,
                color: Colors.white,
                child: InteractiveViewer(
                  clipBehavior: Clip.none,
                  maxScale: 5.0,
                  child: Hero(
                        tag: 'product-${product.id}',
                      child: Image.network(product.image!, fit: BoxFit.contain)),
                ),
              ),

              Positioned(
                top: 20,
                left: 20,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text("Special Offer", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),

          // Details Section
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title!, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text("\$${product.price}", style: TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.w700)),
                SizedBox(height: 20),
                Text("Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text(product.description!, style: TextStyle(fontSize: 14, color: Colors.grey[700], height: 1.5)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: ElevatedButton(onPressed: (){
        cartController.addProduct(product);
      },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: EdgeInsets.symmetric(vertical: 15),

          ),
          child: Text("Add To Cart")),
      
    );
  }
}
