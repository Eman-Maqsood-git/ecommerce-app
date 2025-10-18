import 'package:flutter/material.dart';
import '../models/product.dart';


class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({Key? key, required this.product}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    // Define the dark color for consistency with your app's aesthetic
    const Color primaryDark = Color(0xFF1E1E1E);
    const Color accentOrange = Color(0xFFFF9800);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        backgroundColor: Colors.white,
        foregroundColor: primaryDark,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // IMAGE DISPLAY AREA
            Container(
              height: 300, // Slightly increased height for a better detail view
              color: Colors.white, // Clean white background for the image
              child: product.imageUrl.isNotEmpty
                  ? Image.network(
                product.imageUrl,
                height: 300,
                fit: BoxFit.contain, // <--- CORRECTED: Ensures the whole image is visible
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(child: CircularProgressIndicator(color: primaryDark));
                },
                errorBuilder: (c, o, s) => Center(
                  child: Icon(Icons.broken_image, size: 60, color: Colors.grey[300]),
                ),
              )
                  : Center(
                child: const Icon(Icons.shopping_bag_outlined, size: 60, color: primaryDark),
              ),
            ),

            // PRODUCT DETAILS
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: primaryDark,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: accentOrange, // Use an accent color for price
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryDark,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    product.description.isEmpty
                        ? "A full product description is not currently available for this item."
                        : product.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Simple Add to Cart Button (Aesthetic addition)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Implement 'Add to Cart' logic here
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Added to cart!')),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                      label: const Text(
                        'ADD TO CART',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryDark,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}