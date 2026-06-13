import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/product.dart';

class ShopProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<Product> _products = [];
  final List<Product> _cartItems = [];
  final List<Product> _favoriteItems = [];

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
      _productsSubscription;

  bool _isLoading = true;
  String? _errorMessage;

  ShopProvider() {
    _listenToProducts();
  }

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<Product> get products => List.unmodifiable(_products);

  List<Product> get cartItems => List.unmodifiable(_cartItems);

  List<Product> get favoriteItems => List.unmodifiable(_favoriteItems);

  int get cartCount => _cartItems.length;

  int get favoriteCount => _favoriteItems.length;

  double get cartTotal {
    return _cartItems.fold<double>(
      0.0,
      (sum, item) => sum + item.price,
    );
  }

  List<String> get categories {
    final uniqueCategories = <String>[];

    for (final product in _products) {
      if (!uniqueCategories.contains(product.category)) {
        uniqueCategories.add(product.category);
      }
    }

    return uniqueCategories;
  }

  void _listenToProducts() {
    _productsSubscription =
        _firestore.collection('products').snapshots().listen(
      (snapshot) {
        _products
          ..clear()
          ..addAll(
            snapshot.docs.map((doc) {
              return Product.fromFirestore(doc);
            }).toList(),
          );

        _products.sort((a, b) {
          final aNumber = int.tryParse(a.id.replaceAll(RegExp(r'[^0-9]'), ''));
          final bNumber = int.tryParse(b.id.replaceAll(RegExp(r'[^0-9]'), ''));

          if (aNumber != null && bNumber != null) {
            return aNumber.compareTo(bNumber);
          }

          return a.id.compareTo(b.id);
        });

        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (error) {
        _isLoading = false;
        _errorMessage = error.toString();
        notifyListeners();
      },
    );
  }

  List<Product> getProductsByCategory(String category) {
    return _products.where((product) {
      return product.category == category;
    }).toList();
  }

  bool isInCart(String productId) {
    return _cartItems.any((item) {
      return item.id == productId;
    });
  }

  bool isFavorite(String productId) {
    return _favoriteItems.any((item) {
      return item.id == productId;
    });
  }

  void addToCart(Product product) {
    if (!isInCart(product.id)) {
      _cartItems.add(product);
      notifyListeners();
    }
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) {
      return item.id == productId;
    });

    notifyListeners();
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _favoriteItems.removeWhere((item) {
        return item.id == product.id;
      });
    } else {
      _favoriteItems.add(product);
    }

    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _productsSubscription?.cancel();
    super.dispose();
  }
}