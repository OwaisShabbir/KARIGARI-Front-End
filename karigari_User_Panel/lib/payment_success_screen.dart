import 'package:flutter/material.dart';
import 'cart_model.dart';
import 'home_page.dart';

class PaymentSuccessScreen extends StatelessWidget {
  // Theme Colors
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  final String orderId = "ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}";

  PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Success Icon Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: solidSage.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: solidSage,
                size: 100,
              ),
            ),
            const SizedBox(height: 24),

            // Success Text
            const Text(
              "Payment Successful!",
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: darkMocha
              ),
            ),
            const SizedBox(height: 12),

            // Order ID Text
            Text(
              "Your order has been placed successfully.\nOrder ID: $orderId",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  height: 1.5
              ),
            ),

            const SizedBox(height: 60),

            // Back to Home Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  globalCartList.clear();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const KarigariHomeScreen()),
                        (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkMocha,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "BACK TO HOME",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}