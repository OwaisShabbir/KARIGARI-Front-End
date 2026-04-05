import 'package:flutter/material.dart';
import 'cart_model.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Theme Colors
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // Sirf selected items ka total nikalne ke liye logic
  double get subtotal => globalCartList
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + (item.price * (item.quantity ?? 1)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: darkMocha, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Shopping Cart',
          style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          if (globalCartList.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => globalCartList.clear()),
              child: const Text('Clear', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: globalCartList.isEmpty
          ? _buildEmptyState()
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: globalCartList.length,
              itemBuilder: (context, index) => _buildCartCard(globalCartList[index], index),
            ),
          ),
          _buildOrderSummary(),
        ],
      ),
    );
  }

  Widget _buildCartCard(CartItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Row(
        children: [
          // 1. Tick-mark Checkbox
          Checkbox(
            activeColor: solidSage,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            value: item.isSelected,
            onChanged: (val) => setState(() => item.isSelected = val!),
          ),
          // 2. Product Image
          Container(
            width: 75, height: 75,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(image: AssetImage(item.imageUrl), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          // 3. Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: darkMocha)),
                Text(item.vendor, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                const SizedBox(height: 8),
                Text("\$${item.price.toStringAsFixed(2)}",
                    style: const TextStyle(color: solidSage, fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
          ),
          // 4. Quantity Controller
          Column(
            children: [
              _qtyBtn(Icons.add, () => setState(() => item.quantity = (item.quantity ?? 1) + 1)),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text("${item.quantity ?? 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              _qtyBtn(Icons.remove, () => setState(() {
                if ((item.quantity ?? 1) > 1) {
                  item.quantity = (item.quantity ?? 1) - 1;
                } else {
                  globalCartList.removeAt(index);
                }
              })),
            ],
          )
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: softCream, borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, size: 16, color: darkMocha),
      ),
    );
  }

  Widget _buildOrderSummary() {
    double tax = subtotal * 0.05;
    double total = subtotal + tax;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)]),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _summaryRow("Subtotal", "\$${subtotal.toStringAsFixed(2)}"),
          const SizedBox(height: 10),
          _summaryRow("Tax (5%)", "\$${tax.toStringAsFixed(2)}"),
          const Divider(height: 30),
          _summaryRow("Grand Total", "\$${total.toStringAsFixed(2)}", isBold: true),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: subtotal > 0 ? () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CheckoutPage())) : null,
              style: ElevatedButton.styleFrom(
                  backgroundColor: darkMocha,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 0),
              child: const Text("PROCEED TO CHECKOUT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: isBold ? darkMocha : Colors.grey, fontSize: isBold ? 18 : 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(color: isBold ? solidSage : darkMocha, fontSize: isBold ? 20 : 14, fontWeight: isBold ? FontWeight.bold : FontWeight.w600)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 100, color: solidSage.withOpacity(0.3)),
          const SizedBox(height: 16),
          const Text("Your cart is empty!", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkMocha)),
          const SizedBox(height: 8),
          const Text("Go add some amazing designs.", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}