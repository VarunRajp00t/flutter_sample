import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_project2/screens/authscreens/login_screen.dart';
import '../../controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  // Controller ko find kiya
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          Obx(() {

            final user = authController.firebaseUser.value;

            return Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.blue[800],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, size: 60, color: Colors.blue[800])
                    ),
                    SizedBox(height: 15),
                    Text(
                        user?.email ?? "Guest User",
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)
                    ),
                    Text(
                        "Pro Member",
                        style: TextStyle(color: Colors.white70, fontSize: 14)
                    ),
                  ],
                ),
              ),
            );
          }),

          SizedBox(height: 20),

          // Menu Items
          ListTile(
              leading: Icon(Icons.shopping_bag, color: Colors.blue),
              title: Text("My Orders"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16)
          ),
          ListTile(
              leading: Icon(Icons.favorite, color: Colors.pink),
              title: Text("Wishlist"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16)
          ),
          ListTile(
              leading: Icon(Icons.location_on, color: Colors.orange),
              title: Text("Addresses"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16)
          ),

          Divider(),

          // Logout Button
          ListTile(
              onTap: () {
                // Confirmation Dialog (Optional par professional lagta hai)
                Get.defaultDialog(
                    title: "Logout",
                    middleText: "Are you sure you want to logout?",
                    textConfirm: "Yes",
                    textCancel: "No",
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      authController.logOut();
                      Get.to(LoginScreen());
                    }
                );
              },
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))
          ),
        ],
      ),
    );
  }
}