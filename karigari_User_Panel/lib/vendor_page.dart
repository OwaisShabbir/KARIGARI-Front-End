import 'package:flutter/material.dart';
import 'cart_page.dart';

class VendorPage extends StatelessWidget {
  const VendorPage({super.key});

  // --- Theme Colors ---
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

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
          'Karigari Vendors',
          style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage()));
            },
            icon: const Icon(Icons.shopping_bag_outlined, color: darkMocha),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Search Bar ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: solidSage),
                  hintText: "Search fabric type or city...",
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),
            ),
          ),

          // --- Section Header ---
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Text(
              "VERIFIED ARTISANS & VENDORS",
              style: TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                  color: Colors.grey,
                  fontSize: 11
              ),
            ),
          ),

          // --- Vendor List ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildVendorCard(
                  "Indus Carpets",
                  "Lahore, Pakistan",
                  "PREMIUM CARPETS",
                  4.9,
                  "240+ Reviews",
                  const Color(0xFF5D6D7E),
                ),
                _buildVendorCard(
                  "Luxe Drapes",
                  "Islamabad, Pakistan",
                  "CUSTOM CURTAINS",
                  4.8,
                  "112+ Reviews",
                  const Color(0xFFD4AC0D),
                ),
                _buildVendorCard(
                  "Pak Bedding",
                  "Karachi, Pakistan",
                  "COTTON BEDSHEETS",
                  4.7,
                  "190+ Reviews",
                  const Color(0xFFA04000),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildVendorCard(String name, String location, String category, double rating, String reviews, Color logoBg) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Vendor Logo Placeholder
              Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  color: logoBg.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.storefront_outlined, color: logoBg, size: 30),
              ),
              const SizedBox(width: 16),
              // Vendor Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: darkMocha)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 14, color: solidSage),
                        const SizedBox(width: 4),
                        Text(location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: solidSage.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(category, style: const TextStyle(color: solidSage, fontSize: 9, fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ),
              // Rating Section
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                      Text(" $rating", style: const TextStyle(fontWeight: FontWeight.bold, color: darkMocha)),
                    ],
                  ),
                  Text(reviews, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Verified Karigari Partner",
                  style: TextStyle(color: Colors.grey, fontSize: 11, fontStyle: FontStyle.italic)),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkMocha,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
                child: const Text("View Profile", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.grid_view_rounded, "SIZE", () => Navigator.pop(context)),
              _navItem(Icons.palette_outlined, "COLOR", () {}),
              _navItem(Icons.auto_fix_high, "AI DESIGN", () {}),
              _navItem(Icons.engineering_outlined, "HIRE", () {}, isActive: true),
              _navItem(Icons.view_in_ar, "AR VIEW", () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, VoidCallback onTap, {bool isActive = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: isActive ? solidSage : Colors.grey[400]),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                  fontSize: 8,
                  color: isActive ? solidSage : Colors.grey[400],
                  fontWeight: isActive ? FontWeight.w900 : FontWeight.normal,
                  letterSpacing: 0.5
              ),
            ),
          ],
        ),
      ),
    );
  }
}