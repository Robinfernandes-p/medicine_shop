// homepage butons/CartPage.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:presai/homepage%20butons/PaymentPage.dart';
import 'AppHeader.dart';
import 'CartController.dart';

class CartPage extends StatelessWidget {
  final CartController cartController = Get.find<CartController>();
  final String phoneNumber = "9876543210";
  final TextEditingController searchController = TextEditingController(); // Add searchController

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      body: SafeArea(
        child: Column(
          children: [
            Hero(
              tag: "appHeader",
              child: Material(
                color: Colors.transparent,
                child: AppHeader(
                  phoneNumber: phoneNumber,
                  searchController: searchController, // Pass searchController
                  cartController: cartController, // Pass cartController
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(() {
                if (cartController.cartItems.isEmpty) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 80,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Your cart is empty",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: cartController.cartItems.length,
                        itemBuilder: (context, index) {
                          final item = cartController.cartItems[index];
                          final quantity = item['quantity'] as int;
                          final price = double.tryParse(item['price'] ?? "0") ?? 0;
                          final subtotal = item['totalPrice'] as double? ?? (price * quantity);

                          return TweenAnimationBuilder(
                            duration: Duration(milliseconds: 400 + (index * 100)),
                            tween: Tween<double>(begin: 0, end: 1),
                            builder: (context, value, child) => Transform.translate(
                              offset: Offset(0, 50 * (1 - value)),
                              child: Opacity(opacity: value, child: child),
                            ),
                            child: Card(
                              elevation: 6,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF74EBD5), Color(0xFFACB6E5)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Hero(
                                        tag: item['name'],
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Image.asset(
                                            item['imageUrl']!,
                                            width: 70,
                                            height: 70,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item['name']!,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              "₹${price.toStringAsFixed(2)}",
                                              style: const TextStyle(
                                                fontSize: 15,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            AnimatedSwitcher(
                                              duration: const Duration(milliseconds: 300),
                                              transitionBuilder: (child, anim) => ScaleTransition(
                                                scale: anim,
                                                child: child,
                                              ),
                                              child: Text(
                                                "Subtotal: ₹${subtotal.toStringAsFixed(2)}",
                                                key: ValueKey(subtotal),
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black87,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.remove_circle,
                                              color: Colors.redAccent,
                                              size: 28,
                                            ),
                                            onPressed: () {
                                              if (quantity > 1) {
                                                cartController.updateQuantity(item, quantity - 1);
                                              }
                                            },
                                          ),
                                          AnimatedSwitcher(
                                            duration: const Duration(milliseconds: 250),
                                            transitionBuilder: (child, anim) => ScaleTransition(
                                              scale: anim,
                                              child: child,
                                            ),
                                            child: Text(
                                              "$quantity",
                                              key: ValueKey(quantity),
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.add_circle,
                                              color: Colors.greenAccent,
                                              size: 28,
                                            ),
                                            onPressed: () {
                                              cartController.updateQuantity(item, quantity + 1);
                                            },
                                          ),
                                        ],
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.redAccent,
                                        ),
                                        onPressed: () {
                                          cartController.removeFromCart(item);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, -4)),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Total:",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Obx(
                                    () => AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  child: Text(
                                    "₹${cartController.totalPrice.toStringAsFixed(2)}",
                                    key: ValueKey(cartController.totalPrice),
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.amberAccent,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pinkAccent,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                elevation: 6,
                              ),
                              onPressed: () {
                                Get.to(
                                      () => PaymentPage(
                                    totalAmount: cartController.totalPrice,
                                    orderedItems: cartController.cartItems.toList(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Proceed to Checkout",
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}