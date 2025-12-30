import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:my_project2/controllers/product_controller.dart';
import '../models/product.dart';

class CartController extends GetxController {
  // Reactive map for UI updates
  var _products = {}.obs;

  final Box _cartBox = Hive.box('cartBox');

  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration(seconds: 1), () {
      loadCartFromHive();
    });
  }


  // CartController ke andar ye change karein
  void loadCartFromHive() {
    final productController = Get.find<ProductController>();

    // Use ever() to watch products list. Jaise hi products load honge, ye chalega.
    ever(productController.products, (_) {
      if (_cartBox.isNotEmpty && _products.isEmpty) { // Sirf ek baar load ho
        _cartBox.toMap().forEach((id, quantity) {
          var match = productController.products.firstWhereOrNull(
                  (p) => p.id.toString() == id.toString()
          );

          if (match != null) {
            _products[match] = quantity;
          }
        });
      }
    });
  }

  void saveToHive(Product product, int quantity) {
    if (quantity > 0) {
      _cartBox.put(product.id.toString(), quantity);
    } else {
      _cartBox.delete(product.id.toString());
    }
  }

  void addProduct(Product product) {
    if (_products.containsKey(product)) {
      _products[product] += 1;
    } else {
      _products[product] = 1;
    }
    saveToHive(product, _products[product]);
    Get.snackbar("Cart", "${product.title} added",
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1));
  }

  void removeProduct(Product product) {
    if (_products.containsKey(product)) {
      if (_products[product] == 1) {
        _products.remove(product);
        _cartBox.delete(product.id.toString()); // Hive se delete
      } else {
        _products[product] -= 1;
        saveToHive(product, _products[product]); // Hive update
      }
    }
  }

  get products => _products;

  String get total {
    if (_products.isEmpty) return "0.00";
    double total = _products.entries
        .map((entry) => (entry.key.price ?? 0) * entry.value)
        .reduce((value, element) => value + element);
    return total.toStringAsFixed(2);
  }

  void clearCart() {
    _products.clear();
    _cartBox.clear(); // Hive box ko poora khali kar do
  }
}