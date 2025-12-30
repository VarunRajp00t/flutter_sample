import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_project2/controllers/cart_controller.dart';
import 'package:my_project2/controllers/product_controller.dart';
import 'package:my_project2/screens/authscreens/login_screen.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_project2/screens/splash_screen.dart';
import 'package:hive/hive.dart';
import 'controllers/auth_controller.dart';
import 'controllers/navigation_controller.dart';


void main()async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  await Hive.initFlutter();

  await Hive.openBox('cartBox');
  await Hive.openBox('wishlistBox');

  await GetStorage.init();

  Get.put(ProductController());
  Get.put(CartController());
  Get.put(NavigationController());
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 500),
      title: 'Flutter Demo',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light,

        home: Obx(() {
          return Get.find<AuthController>().firebaseUser.value == null
              ? LoginScreen()
              :SplashScreen() ;
        }),
    );
  }
}

