import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String author;
  final String description;
  final double price;
  final String imagePath;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.author,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.category,
  });

  factory Product.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};

    return Product(
      id: doc.id,
      name: data['name'] ?? '',
      author: data['author'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      imagePath: data['imagePath'] ?? '',
      category: data['category'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'author': author,
      'description': description,
      'price': price,
      'imagePath': imagePath,
      'category': category,
    };
  }
}