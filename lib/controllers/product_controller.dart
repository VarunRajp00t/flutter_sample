import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart'; // Hive import karein
import 'package:my_project2/models/product.dart';
import 'package:my_project2/services/product_services.dart';

class ProductController extends GetxController {
  final productServices = ProductServices();

  RxList<Product> _products = <Product>[].obs;
  RxList<Product> filteredList = <Product>[].obs;
  RxList<Product> wishlist = <Product>[].obs;
  RxBool isLoading = false.obs;

  final Box _wishBox = Hive.box('wishlistBox');

  var selectedCategory = "All".obs;
  RxList<Product> get products => _products;

  @override
  void onInit() {
    super.onInit();
    getProduct();
  }

  void getProduct() async {
    try {
      isLoading.value = true;
      var response = await productServices.getProducts();

      if (response != null) {
        _products.assignAll(response);
        filteredList.assignAll(response);

        // Products load hone ke baad Hive se Wishlist load karein
        loadWishlistFromHive();
      }
    } catch (e) {
      Get.snackbar(
        "Error", "Internet is Low!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // 1. Hive se Wishlist load karne ka function
  void loadWishlistFromHive() {
    if (_wishBox.isNotEmpty) {
      // Hive mein humne sirf IDs save ki hain (True/False ke saath)
      for (var id in _wishBox.keys) {
        var product = _products.firstWhereOrNull((p) => p.id.toString() == id.toString());
        if (product != null) {
          wishlist.add(product);
        }
      }
    }
  }

  // 2. Wishlist toggle aur Hive update
  void toggleWishlist(Product product) {
    String productId = product.id.toString();

    if (wishlist.contains(product)) {
      wishlist.remove(product);
      _wishBox.delete(productId); // Hive se delete karein
      Get.snackbar("Removed", "Removed from Wishlist",
          snackPosition: SnackPosition.BOTTOM, duration: Duration(milliseconds: 800));
    } else {
      wishlist.add(product);
      _wishBox.put(productId, true); // Hive mein save karein
      Get.snackbar("Added", "Added to Wishlist",
          snackPosition: SnackPosition.BOTTOM, duration: Duration(milliseconds: 800));
    }
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    if (category == 'All') {
      filteredList.assignAll(_products);
    } else {
      filteredList.assignAll(
          _products.where((p) => p.category?.toLowerCase() == category.toLowerCase()).toList()
      );
    }
  }

  void searchProduct(String query) {
    if (query.isEmpty) {
      filteredList.assignAll(_products);
    } else {
      filteredList.assignAll(
          _products.where((p) =>
              p.title!.toLowerCase().contains(query.toLowerCase())
          ).toList()
      );
    }
  }
}