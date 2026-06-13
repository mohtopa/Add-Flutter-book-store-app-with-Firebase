import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shop_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const Color primaryColor = Color(0xFF1E5AA8);
  static const Color textColor = Color(0xFF1F2937);
  static const Color secondTextColor = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();
    final cartItems = shop.cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('السلة'),
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                'السلة فارغة حاليًا',
                style: TextStyle(
                  fontSize: 16,
                  color: secondTextColor,
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final book = cartItems[index];

                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              book.imagePath,
                              width: 58,
                              height: 58,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) {
                                return Container(
                                  width: 58,
                                  height: 58,
                                  color: const Color(0xFFE5E7EB),
                                  child: const Icon(Icons.menu_book),
                                );
                              },
                            ),
                          ),
                          title: Text(
                            book.name,
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '${book.author}\n${book.price.toStringAsFixed(0)} ر.س',
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                              color: secondTextColor,
                              height: 1.5,
                            ),
                          ),
                          isThreeLine: true,
                          trailing: IconButton(
                            onPressed: () {
                              context
                                  .read<ShopProvider>()
                                  .removeFromCart(book.id);
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 12,
                          offset: Offset(0, -4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'الإجمالي',
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 18,
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          '${shop.cartTotal.toStringAsFixed(0)} ر.س',
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontSize: 18,
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}