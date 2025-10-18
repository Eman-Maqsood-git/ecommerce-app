import 'package:flutter/foundation.dart';

class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromMap(String id, Map<String, dynamic> data) {
    // 1. Determine the product title dynamically from the document keys.
    // The field name (e.g., 'Boots') is used as the title.
    // We filter out common property keys.
    String titleKey = data.keys.firstWhere(
          (key) => key != 'available' && key != 'currency' && key != 'price' && key != 'url',
      orElse: () => data['title'] ?? 'Untitled Product',
    );

    return Product(
      id: id,
      // Use the key found (e.g., 'Boots') as the title
      title: titleKey,
      // Assuming no dedicated description field, use a default value
      description: data['description'] ?? 'No product description available.',
      // Ensure price is converted safely to a double
      price: (data['price'] is num ? data['price'] : 0).toDouble(),
      // The 'url' field holds the image link
      imageUrl: data['url'] ?? '',
    );
  }
}