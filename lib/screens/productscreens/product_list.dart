
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_project2/componants/AppBar_icon.dart';
import 'package:my_project2/componants/build_shimmer.dart';
import 'package:my_project2/componants/chips_categories.dart';
import 'package:my_project2/componants/circular_categories.dart';
import 'package:my_project2/componants/flash_sale.dart';
import 'package:my_project2/componants/home_drawer.dart';
import 'package:my_project2/componants/search_bar.dart';
import 'package:my_project2/controllers/product_controller.dart';
import 'package:my_project2/screens/productscreens/product_details_screen.dart';
import '../../controllers/cart_controller.dart';


class ProductList extends StatelessWidget {
final controller = Get.find<ProductController>();
final cartController = Get.find<CartController>();

@override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("ProShop", style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
           AppBarIcon()
          ],
        ),

        drawer: HomeDrawer(),

body:SingleChildScrollView(
  child: Column(
      children: [
  // 1. Header (ProShop)
  Padding(
  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text("ProShop", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue[800])),
      Icon(Icons.notifications_none_outlined, size: 28),
    ],
  ),
),

      // 2. Search Bar
     SearchBaar(),

      // 3. Circular Categories
        CircularCategories(),

      // 4. Banner Slider
        CarouselSlider(
          options: CarouselOptions(height: 150.0, autoPlay: true, enlargeCenterPage: true),
          items: [
            'https://img.freepik.com/free-vector/horizontal-sale-banner-template_23-2148897328.jpg',
            'https://static.vecteezy.com/system/resources/thumbnails/001/060/147/small/transpotation-or-food-delivery-by-scooter.jpg',
          ].map((i) => Builder(builder: (context) => Container(
            margin: EdgeInsets.symmetric(horizontal: 5.0),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), image: DecorationImage(image: NetworkImage(i), fit: BoxFit.cover)),
          ))).toList(),
        ),

      // 5. Flash Sale Section
    FlashSale(),

      // 6. Section Title
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Trending Products", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("See All", style: TextStyle(color: Colors.blue)),
          ],
        ),
      ),

      // 7. Chips Categories
        ChipsCategories(),

      // 8. Product Grid (FIXED: No Expanded here)
      Obx(() {
        if (controller.isLoading.value) {
          return BuildShimmer();
        }
        return GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.filteredList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10),
          itemBuilder: (context, index) {
            var product = controller.filteredList[index];
            return GestureDetector(
              onTap: () {
                Get.to(ProductDetailsScreen(), arguments: product);
              },
              child: Stack(
                children: [
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Hero(
                              tag: 'product-${product.id}',
                              child: Image.network(
                                product.image ?? '',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title ?? " ",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  // Discounted Price
                                  Text(
                                    "\$${product.price}",
                                    style: TextStyle(color: Colors.green, fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(width: 8),
                                  // Original Price (Strikethrough)
                                  Text(
                                    "\$${(product.price! * 1.2).toStringAsFixed(2)}",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  Positioned(
                    right: 5,
                    top: 5,
                    child: Obx(() => IconButton(
                      icon: Icon(
                        controller.wishlist.contains(product)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: controller.wishlist.contains(product)
                            ? Colors.red
                            : Colors.grey,
                      ),
                      onPressed: () => controller.toggleWishlist(product),
                    )),
                  ),
                ],
              ),
            );
          },
        );
        }),
    ],
  ),
)
    );
  }
}