import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import 'product_detail_screen.dart';

// Consistent Color Palette for an Elegant Look
const Color primaryDark = Color(0xFF1E1E1E); // Very dark gray/near black
const Color accentGreen = Color(0xFF4CAF50); // Subtle green accent for sales/links
const Color backgroundLight = Color(0xFFF7F7FF); // Off-white for background

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  // Widget to build the navigation links (SHOP, NEW ARRIVALS, etc.)
  Widget _buildTopNavigation(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: primaryDark,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      backgroundColor: backgroundLight,

      body: CustomScrollView(
        slivers: [
          // The Flexible App Bar (Header Area)
          SliverAppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            elevation: 1,
            pinned: true,
            centerTitle: true,
            toolbarHeight: 56 + 36,

            title: Column(
              children: [
                // Brand Title
                const Text(
                  'EMAN\'S BRAND',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: primaryDark,
                    letterSpacing: 2.5,
                  ),
                ),
                const SizedBox(height: 10),
                // Top Navigation Links (Centered)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTopNavigation('SHOP'),
                    _buildTopNavigation('FINAL STOCK'),
                    _buildTopNavigation('NEW ARRIVALS'),
                    _buildTopNavigation('ABOUT US'),
                  ],
                ),
              ],
            ),

            actions: [
              IconButton(
                icon: const Icon(Icons.logout, color: primaryDark, size: 20),
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
            ],
          ),

          // The Product Grid Content
          productProvider.loading
              ? const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 50.0),
              child: Center(child: CircularProgressIndicator(color: primaryDark)),
            ),
          )
              : productProvider.products.isEmpty
              ? const SliverToBoxAdapter(
            child: Center(
              child: Text(
                'No products found.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          )
              : SliverPadding(
            padding: const EdgeInsets.all(10.0),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // <--- CHANGED: Three images per row
                childAspectRatio: 1.0, // <--- CHANGED: Make each grid item square
                crossAxisSpacing: 8, // Reduced spacing for denser grid
                mainAxisSpacing: 8,   // Reduced spacing
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final product = productProvider.products[index];
                  return _buildProductGridItem(context, product);
                },
                childCount: productProvider.products.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Extracted widget for a clean, single grid item card
  Widget _buildProductGridItem(BuildContext context, product) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (ctx) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        // This Column now holds ONLY the image, as text goes below.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded( // <--- Image now takes up all available space in the square
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5), // Apply radius to all sides
                child: Container( // Wrap Image.network in a Container for background
                  color: Colors.white, // Background for BoxFit.contain
                  child: product.imageUrl.isNotEmpty
                      ? Image.network(
                    product.imageUrl,
                    fit: BoxFit.contain, // Show whole image
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(color: primaryDark, strokeWidth: 2),
                      );
                    },
                    errorBuilder: (c, o, s) => Center(
                      child: Icon(Icons.broken_image, size: 30, color: Colors.grey[300]), // Smaller icon for 3-per-row
                    ),
                  )
                      : Center(
                    child: const Icon(Icons.shopping_bag, size: 30, color: primaryDark), // Smaller icon
                  ),
                ),
              ),
            ),
            // Moved product details (title, price) OUTSIDE of the image area
            // into a separate section below the image, within the same Card.
            // This is how the "Timeless" layout works with text below images in a grid.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), // Reduced padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600, // Slightly less bold
                      fontSize: 13, // Smaller font for title
                      color: primaryDark,
                      height: 1.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2), // Reduced spacing
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12, // Smaller font for price
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}