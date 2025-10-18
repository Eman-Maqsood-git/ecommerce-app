import 'package:flutter/material.dart';
import '../service/product_service.dart';
import '../models/product.dart';


class ProductProvider with ChangeNotifier {
  // Initialize with the concrete ProductService implementation
  final ProductService _service = ProductService();
  List<Product> products = [];
  bool loading = true;


  ProductProvider() {
    // Start listening to the stream immediately
    _service.productsStream().listen((list) {
      products = list;
      loading = false;
      notifyListeners();
    });
  }
}