// lib/service/product_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  // Reference to the 'Products' collection in Firestore
  final CollectionReference _productCollection =
  FirebaseFirestore.instance.collection('Products');

  // Stream to get real-time updates of all products
  Stream<List<Product>> productsStream() {
    return _productCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        // Use the fromMap factory to convert the document to a Product object
        return Product.fromMap(doc.id, doc.data()! as Map<String, dynamic>);
      }).toList();
    });
  }
}