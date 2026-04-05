import 'package:flutter/material.dart';
import 'cart_model.dart';
import 'package:flutter/services.dart';
import 'dart:typed_data';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  // --- Theme Colors ---
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // --- Download Simulation Logic ---
  Future<void> _downloadDesign(BuildContext context, String assetPath, String title) async {
    try {
      // 1. Loading SnackBar with Progress Indicator
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const SizedBox(
                width: 20, height: 20,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              ),
              const SizedBox(width: 15),
              Text("Downloading $title..."),
            ],
          ),
          backgroundColor: darkMocha,
        ),
      );

      // 2. Asset loading simulation
      ByteData data = await rootBundle.load(assetPath);
      Uint8List bytes = data.buffer.asUint8List();

      // Artificial delay to feel like a real download
      await Future.delayed(const Duration(seconds: 2));

      // 3. Success Message
      if (context.mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("✓ $title saved to Gallery!"),
            backgroundColor: solidSage,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Download failed. Please check storage."),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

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
          'My Purchases',
          style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: globalOrderHistory.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: globalOrderHistory.length,
        itemBuilder: (context, index) {
          // Show newest orders first
          final item = globalOrderHistory.reversed.toList()[index];
          return _buildOrderCard(context, item);
        },
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(item.imageUrl, width: 75, height: 75, fit: BoxFit.cover),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: darkMocha),
                    ),
                    Text(
                      "Vendor: ${item.vendor}",
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "\$${(item.price * item.quantity).toStringAsFixed(2)}",
                      style: const TextStyle(color: solidSage, fontWeight: FontWeight.w900, fontSize: 15),
                    ),
                  ],
                ),
              ),
              const Column(
                children: [
                  Icon(Icons.check_circle, color: solidSage, size: 24),
                  SizedBox(height: 4),
                  Text("PAID", style: TextStyle(color: solidSage, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, thickness: 0.5),
          ),
          InkWell(
            onTap: () => _downloadDesign(context, item.imageUrl, item.title),
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_download_rounded, color: darkMocha, size: 22),
                  SizedBox(width: 10),
                  Text(
                    "DOWNLOAD SOURCE FILE",
                    style: TextStyle(
                      color: darkMocha,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                      letterSpacing: 1.1,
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 100, color: solidSage.withOpacity(0.2)),
          const SizedBox(height: 20),
          const Text(
            "No Purchases Found",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkMocha),
          ),
          const SizedBox(height: 8),
          const Text(
            "Items you buy will appear here for download.",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }
}