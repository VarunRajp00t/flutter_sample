import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_project2/screens/authscreens/login_screen.dart';

import '../controllers/auth_controller.dart';

class HomeDrawer extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();


  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Obx(() {

            final user = authController.firebaseUser.value;

            return UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.blue[800]),
              ),

              accountName: Text(
                user?.displayName ?? "Pro User",
                style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
              ),

              accountEmail: Text(user?.email ?? "No Email Found"),
              decoration: BoxDecoration(color: Colors.blue[800]),
            );
          }),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Home"),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.red),
            title: Text("My Wishlist"),
            onTap: () {
              Get.back();
              // Get.to(() => WishlistScreen()); // Hum ise banayenge
            },
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag),
            title: Text("My Orders"),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.grey),
            title: Text("Logout"),
            onTap: () {
              Get.to(()=>LoginScreen()); // Drawer close karo
              authController.logOut();
            },
          ),


        ],
      ),
    );
  }
}
