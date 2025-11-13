import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_figma_clone/models/ecommerce_models.dart';
import 'package:flutter_figma_clone/models/product_models.dart';

class DataService {
  static Future<EcommerceJson> loadEcommerceData() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/ecommerce.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      return EcommerceJson.fromJson(jsonData);
    } catch (e, stackTrace) {
      print('Error loading ecommerce data: $e');
      print('Stack trace: $stackTrace');
      throw Exception('Failed to load ecommerce data: $e');
    }
  }

  static Future<ProductDetailsJson> loadProductDetailsData() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/product_details.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      return ProductDetailsJson.fromJson(jsonData);
    } catch (e, stackTrace) {
      print('Error loading product details data: $e');
      print('Stack trace: $stackTrace');
      throw Exception('Failed to load product details data: $e');
    }
  }
}
