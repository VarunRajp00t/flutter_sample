import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';

class ChipsCategories extends StatelessWidget {


  final List<String> categories = ["All", "electronics", "jewelery", "men's clothing", "women's clothing"];

  final controller = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) => Obx(() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: ChoiceChip(
            label: Text(categories[index]),
            selected: controller.selectedCategory.value == categories[index],
            onSelected: (bool selected) => controller.filterByCategory(categories[index]),
          ),
        )),
      ),
    );
  }
}
