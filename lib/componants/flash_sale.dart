import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';

class FlashSale extends StatelessWidget {
  final controller = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  // GridView se thoda upar ye widget add karein
  Widget buildFlashSale(ProductController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Text("Flash Sale", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
        ),
        Container(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              var product = controller.products[index];
              return Container(
                width: 130,
                margin: EdgeInsets.only(left: 15),
                child: Column(
                  children: [
                    Image.network(product.image!, height: 100, fit: BoxFit.contain),
                    Text(product.title!, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text("\$${product.price}", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return   Obx(() => controller.products.isEmpty ? SizedBox() : buildFlashSale(controller));
  }
}
