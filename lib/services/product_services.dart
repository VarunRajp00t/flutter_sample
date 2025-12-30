import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_project2/models/product.dart';

class ProductServices {
  final String baseUrl = "https://fakestoreapi.com/products";

  Future<List<Product>?> getProducts() async {
    var response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List jsonRes = jsonDecode(response.body);
      return jsonRes.map((data) => Product.fromJson(data)).toList();
    } else {
      return null;
    }
  }
}
