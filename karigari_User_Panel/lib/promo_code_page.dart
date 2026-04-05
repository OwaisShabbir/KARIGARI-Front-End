import 'package:flutter/material.dart';

class PromoCodePage extends StatelessWidget {
  const PromoCodePage({super.key});

  // Karigari Theme Colors
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Promo Code',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "All Offers for you",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkMocha),
            ),
            const SizedBox(height: 15),
            
            // Search / Input Box
            TextField(
              decoration: InputDecoration(
                hintText: "Enter Promo Code",
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.withOpacity(0.5)),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Coupon List
            _buildCouponCard("Flat 100% off on Groceries", "Deal", Colors.indigoAccent),
            _buildCouponCard("Use coupon get 50% off", "Deal", Colors.indigoAccent),
            _buildCouponCard("Flat 100% off on Groceries", "Deal", Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildCouponCard(String title, String tag, Color tagColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Stack(
        children: [
          // Main Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(4)),
                  child: Text(tag, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkMocha)),
                const SizedBox(height: 4),
                const Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting \$3.55",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("T&C", style: TextStyle(color: solidSage, fontWeight: FontWeight.bold, fontSize: 12)),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: solidSage,
                        elevation: 0,
                        minimumSize: const Size(80, 30),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      child: const Text("Apply", style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ],
                )
              ],
            ),
          ),
          
          // Ticket Cut Outs (Circles on sides)
          Positioned(
            left: -10,
            top: 60,
            child: Container(
              height: 20,
              width: 20,
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.withOpacity(0.2))),
            ),
          ),
          Positioned(
            right: -10,
            top: 60,
            child: Container(
              height: 20,
              width: 20,
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.withOpacity(0.2))),
            ),
          ),
        ],
      ),
    );
  }
}