import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_project2/screens/productscreens/product_list.dart';
import 'package:my_project2/screens/authscreens/profile_screen.dart';
import 'package:get/get.dart';
import '../controllers/navigation_controller.dart';
import 'cartscreens/cart_list.dart';

class MainScreen extends StatelessWidget {
  final navState = Get.put(NavigationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
        index: navState.selectedIndex.value,
        children: [
          ProductList(), // Home Page
          CartList(),    // Cart Page
          ProfileScreen(), // Naya Profile Page
        ],
      )),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: navState.selectedIndex.value,
        onTap: (index) => navState.selectedIndex.value = index,
        selectedItemColor: Colors.blueAccent,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      )),
    );
  }
}