import 'package:flutter/material.dart';
import 'cart_model.dart';
// Note: Ensure payment_success_screen.dart exists in your project
import 'payment_success_screen.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // --- Theme Colors ---
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // --- Logic: Only calculate selected items ---
  double get subtotal => globalCartList
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + (item.price * item.quantity));

  int get totalItems => globalCartList
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + item.quantity);

  String selectedPayment = "JazzCash";

  @override
  Widget build(BuildContext context) {
    double tax = subtotal * 0.05;
    double totalAmount = subtotal + tax;

    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: darkMocha, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Checkout',
            style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Order Summary Card ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Order Summary", style: TextStyle(color: Colors.grey, fontSize: 13)),
                      const SizedBox(height: 6),
                      Text("$totalItems Selected Items",
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: darkMocha)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text("Grand Total", style: TextStyle(color: Colors.grey, fontSize: 13)),
                      const SizedBox(height: 6),
                      Text("\$${totalAmount.toStringAsFixed(2)}",
                          style: const TextStyle(color: solidSage, fontWeight: FontWeight.w900, fontSize: 20)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text("Payment Method",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: darkMocha)),
            const SizedBox(height: 16),

            _buildJazzCashSection(),

            const SizedBox(height: 24),
            const Text("Billing Details",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: darkMocha)),
            const SizedBox(height: 16),
            _buildInputField("Full Name", "Enter your full name"),
            const SizedBox(height: 16),
            _buildInputField("Email Address", "name@example.com"),

            const SizedBox(height: 32),
            _buildSecureFooter(),

            const SizedBox(height: 20),

            // --- Payment Button ---
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (totalItems > 0) {
                    setState(() {
                      // Move only selected items to history
                      globalOrderHistory.addAll(globalCartList.where((item) => item.isSelected));
                      // Remove only selected items from cart
                      globalCartList.removeWhere((item) => item.isSelected);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Verifying JazzCash Transaction..."),
                          duration: Duration(milliseconds: 1200),
                          backgroundColor: darkMocha,
                        )
                    );

                    Future.delayed(const Duration(milliseconds: 1500), () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => PaymentSuccessScreen()),
                      );
                    });
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please select items in cart first!"))
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkMocha,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text(
                  "Pay Now • \$${totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildJazzCashSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                  color: const Color(0xFFE51A27), // JazzCash Original Red
                  borderRadius: BorderRadius.circular(12)
              ),
              child: const Center(
                  child: Text("Jazz\nCash",
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center
                  )
              ),
            ),
            title: const Text("JazzCash Wallet", style: TextStyle(fontWeight: FontWeight.bold, color: darkMocha)),
            trailing: Radio(
              value: "JazzCash",
              groupValue: selectedPayment,
              activeColor: solidSage,
              onChanged: (val) => setState(() => selectedPayment = val.toString()),
            ),
          ),
          const Divider(height: 24),
          TextField(
            style: const TextStyle(fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              prefixIcon: const Padding(
                  padding: EdgeInsets.all(14),
                  child: Text("+92", style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold))
              ),
              hintText: "3XX XXXXXXX",
              hintStyle: TextStyle(color: Colors.grey.shade400),
              filled: true,
              fillColor: softCream,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
            keyboardType: TextInputType.phone,
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: darkMocha)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade200)
            ),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: solidSage)
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSecureFooter() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.gpp_good_outlined, size: 18, color: solidSage),
        SizedBox(width: 8),
        Text("Securely processed via Karigari Gateway",
            style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}