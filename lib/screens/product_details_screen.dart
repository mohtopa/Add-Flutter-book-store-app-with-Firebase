import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/shop_provider.dart';
import '../widgets/count_badge_icon.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  static const Color primaryColor = Color(0xFF0F6BFF);
  static const Color textColor = Color(0xFF111827);
  static const Color subTextColor = Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();
    final isFavorite = shop.isFavorite(product.id);
    final isInCart = shop.isInCart(product.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الكتاب'),
        actions: [
          CountBadgeIcon(
            icon: Icons.favorite_border,
            count: shop.favoriteCount,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
          CountBadgeIcon(
            icon: Icons.shopping_cart_outlined,
            count: shop.cartCount,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEAF4FF),
              Color(0xFFF8FBFF),
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x16000000),
                    blurRadius: 16,
                    offset: Offset(0, 7),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  product.imagePath,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x10000000),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'المؤلف: ${product.author}',
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      fontSize: 15,
                      color: subTextColor,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        backgroundColor: const Color(0xFFEAF4FF),
                        side: BorderSide.none,
                        label: Text(
                          product.category,
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Chip(
                        backgroundColor: const Color(0xFFEAF4FF),
                        side: BorderSide.none,
                        label: Text(
                          '${product.price.toStringAsFixed(0)} ر.س',
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'وصف الكتاب',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.8,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {
                if (isInCart) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('الكتاب موجود بالفعل في السلة'),
                    ),
                  );
                  return;
                }

                context.read<ShopProvider>().addToCart(product);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تمت إضافة الكتاب إلى السلة'),
                  ),
                );
              },
              icon: Icon(
                isInCart
                    ? Icons.check_circle_outline
                    : Icons.shopping_cart_outlined,
              ),
              label: Text(
                isInCart ? 'تمت إضافته إلى السلة' : 'إضافة إلى السلة',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                context.read<ShopProvider>().toggleFavorite(product);
              },
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
              ),
              label: Text(
                isFavorite ? 'إزالة من المفضلة' : 'إضافة إلى المفضلة',
              ),
            ),
          ],
        ),
      ),
    );
  }
}