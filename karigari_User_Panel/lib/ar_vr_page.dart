import 'package:flutter/material.dart';

// Inhe apni file names se match karlein
import 'resizer_tool.dart';
import 'recolor_tool.dart';
import 'ai_design_page.dart';
import 'vendor_page.dart';

class ArVrPage extends StatelessWidget {
  const ArVrPage({super.key});

  // Consistent Colors
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'KARIGARI VISUALIZER',
          style: TextStyle(color: darkMocha, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1.5),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: Column(
          children: [
            const Text(
              "Visualize Your Space",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: darkMocha),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              "Choose how you want to experience Karigari luxury textiles",
              style: TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // AR View Card
            _buildSelectionCard(
              context: context,
              icon: Icons.view_in_ar_rounded,
              title: "AR View",
              description: "Real-time placement of products in your actual room using your camera",
              onTap: () => _navigateToExperience(context, "AR Camera Mode", Colors.black),
            ),

            const SizedBox(height: 20),

            // VR View Card
            _buildSelectionCard(
              context: context,
              icon: Icons.vignette_rounded,
              title: "VR View",
              description: "Explore our curated 3D luxury environments and digital showrooms",
              onTap: () => _navigateToExperience(context, "VR Digital Showroom", solidSage),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      // --- Consistent Bottom Navigation ---
      bottomNavigationBar: _buildConsistentBottomNav(context),
    );
  }

  Widget _buildSelectionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                offset: const Offset(0, 8))
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: softCream,
              child: Icon(icon, size: 35, color: solidSage),
            ),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkMocha)),
            const SizedBox(height: 8),
            Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4)
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToExperience(BuildContext context, String title, Color themeColor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: themeColor,
          appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.sensors, size: 80, color: Colors.white),
                const SizedBox(height: 20),
                Text(
                  "Initializing $title...",
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                const CircularProgressIndicator(color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- RE-IMPLEMENTED CONSISTENT BOTTOM NAV ---
  Widget _buildConsistentBottomNav(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      elevation: 20,
      child: SizedBox(
        height: 65,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(context, Icons.grid_view, "SIZE", const ResizerToolScreen()),
            _navItem(context, Icons.palette_outlined, "COLOR", const RecolorToolScreen()),
            _navItem(context, Icons.auto_fix_high, "AI DESIGN", const AiDesignPage()),
            _navItem(context, Icons.engineering_outlined, "VENDOR", const VendorPage()),
            _navItem(context, Icons.view_in_ar, "AR VIEW", null, isActive: true),
          ],
        ),
      ),
    );
  }

  Widget _navItem(BuildContext context, IconData icon, String label, Widget? destination, {bool isActive = false}) {
    return InkWell(
      onTap: isActive || destination == null ? null : () {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => destination));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 26, color: isActive ? solidSage : Colors.grey[400]),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(
            fontSize: 10, 
            fontWeight: FontWeight.w900, 
            color: isActive ? solidSage : Colors.grey[400]
          )),
        ],
      ),
    );
  }
}