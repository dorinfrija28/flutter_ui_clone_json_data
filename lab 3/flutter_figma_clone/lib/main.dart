import 'package:flutter/material.dart';
import 'package:flutter_figma_clone/controllers/home_page_controller.dart';
import 'package:flutter_figma_clone/controllers/product_page_controller.dart';
import 'package:flutter_figma_clone/pages/home_page.dart';
import 'package:flutter_figma_clone/pages/product_page.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/',
          page: () => const HomePage(),
          binding: BindingsBuilder(() {
            Get.put(HomePageController());
          }),
        ),
        GetPage(
          name: '/product-page',
          page: () => const ProductPage(),
          binding: BindingsBuilder(() {
            Get.put(ProductPageController());
          }),
        ),
      ],
    ),
  );
}
