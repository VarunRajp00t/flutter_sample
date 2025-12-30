import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../screens/cartscreens/cart_list.dart';
import '../screens/productscreens/product_list.dart';

class NavigationController extends GetxController {
  // Current tab index
  var selectedIndex = 0.obs;

  // Screens ki list
  final screens = [
    ProductList(), // Aapka Home Screen
    CartList(),          // Aapka Cart Screen
    Center(child: Text("Profile Screen coming soon!")), // Profile placeholder
  ];

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}