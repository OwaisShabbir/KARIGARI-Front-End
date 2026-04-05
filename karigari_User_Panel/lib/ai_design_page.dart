import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Imports (Verify your file names)
import 'cart_model.dart';
import 'cart_page.dart';
import 'resizer_tool.dart';
import 'recolor_tool.dart';
import 'vendor_page.dart';
import 'ar_vr_page.dart';

class AiDesignPage extends StatefulWidget {
  const AiDesignPage({super.key});

  @override
  State<AiDesignPage> createState() => _AiDesignPageState();
}

class _AiDesignPageState extends State<AiDesignPage> {
  XFile? _pickedFile;
  bool _isGenerating = false;
  final ImagePicker _picker = ImagePicker();

  // FIX: Using global list for cart count
  int get cartItemsCount => globalCartList.length;

  // Consistent Theme Colors
  static const Color solidSage = Color(0xFFABC270); // Theme Active Color
  static const Color sunsetOrange = Color(0xFFFDA769);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // Production Parameters
  final TextEditingController _sizeController = TextEditingController();
  final TextEditingController _qualityController = TextEditingController();
  final List<Color> _selectedColors = [];

  final Map<String, List<Color>> _themePalettes = {
    "VINTAGE": [Color(0xFF8B4513), Color(0xFFBC8F8F), Color(0xFFDEB887), Color(0xFF556B2F)],
    "SUNSET": [Color(0xFFFDA769), Color(0xFFCC5500), Color(0xFFFFD700), Color(0xFF8B0000)],
    "KARIGARI": [darkMocha, solidSage, sunsetOrange, Color(0xFFE5D3B3)],
    "MODERN": [Colors.black, Colors.grey, Colors.blueGrey, Colors.white],
  };

  final List<Color> _colorGrid = [
    Colors.red, Colors.pink, Colors.purple, Colors.deepPurple,
    Colors.indigo, Colors.blue, Colors.teal, Colors.green,
    Colors.yellow, Colors.orange, Colors.brown, Colors.black,
  ];

  void _toggleColor(Color color) {
    setState(() {
      if (_selectedColors.contains(color)) {
        _selectedColors.remove(color);
      } else {
        _selectedColors.add(color);
      }
    });
  }

  void _applyTheme(List<Color> theme) {
    setState(() {
      _selectedColors.clear();
      _selectedColors.addAll(theme);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('AI PRODUCTION LAB', 
          style: TextStyle(color: darkMocha, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1.5)),
        centerTitle: true,
        actions: [_buildCartAction(), const SizedBox(width: 8)],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUploadCard(),
            _buildSectionTitle("RECOMMENDED THEMES"),
            _buildThemeSelector(),
            _buildSectionTitle("MANUAL COLOR SELECTOR (EYEDROPPER)"),
            _buildColorGrid(),
            _buildSectionTitle("PRODUCTION SPECS"),
            _buildSpecsInput(),
            const SizedBox(height: 30),
            _buildGenerateButton(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      // --- Updated Bottom Bar ---
      bottomNavigationBar: _buildConsistentBottomNav(context),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11, color: solidSage, letterSpacing: 1.2)),
    );
  }

  Widget _buildUploadCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: solidSage.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: InkWell(
        onTap: () async {
          final XFile? img = await _picker.pickImage(source: ImageSource.gallery);
          if (img != null) setState(() => _pickedFile = img);
        },
        child: _pickedFile == null 
          ? const Column(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                Icon(Icons.add_photo_alternate_outlined, color: solidSage, size: 45),
                SizedBox(height: 10),
                Text("Upload Base Design", style: TextStyle(fontWeight: FontWeight.bold, color: darkMocha)),
                Text("Click to select from gallery", style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(20), 
              child: Container(
                color: const Color(0xFFEEEEEE),
                child: kIsWeb 
                  ? Image.network(_pickedFile!.path, fit: BoxFit.contain) 
                  : Image.file(File(_pickedFile!.path), fit: BoxFit.contain),
              ),
            ),
      ),
    );
  }

  Widget _buildThemeSelector() {
    return SizedBox(
      height: 75,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        children: _themePalettes.entries.map((e) => GestureDetector(
          onTap: () => _applyTheme(e.value),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
            child: Column(
              children: [
                Row(children: e.value.map((c) => Container(width: 12, height: 12, margin: const EdgeInsets.symmetric(horizontal: 1), decoration: BoxDecoration(color: c, shape: BoxShape.circle))).toList()),
                const SizedBox(height: 8),
                Text(e.key, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: darkMocha)),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildColorGrid() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 6, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemCount: _colorGrid.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Container(
              decoration: const BoxDecoration(shape: BoxShape.circle, gradient: SweepGradient(colors: [Colors.red, Colors.yellow, Colors.green, Colors.blue, Colors.red])),
              child: const Icon(Icons.colorize, color: Colors.white, size: 18),
            );
          }
          final color = _colorGrid[index - 1];
          final isSelected = _selectedColors.contains(color);
          return GestureDetector(
            onTap: () => _toggleColor(color),
            child: Container(
              decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: isSelected ? sunsetOrange : Colors.grey.withOpacity(0.1), width: isSelected ? 3 : 1)),
              child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 14) : null,
            ),
          );
        },
      ),
    );
  }

  Widget _buildSpecsInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(child: _buildInputField("SIZE", "9x12 ft", _sizeController)),
          const SizedBox(width: 15),
          Expanded(child: _buildInputField("QUALITY", "1.5M Pixels", _qualityController)),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String hint, TextEditingController ctrl) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: solidSage)),
      const SizedBox(height: 8),
      TextField(
        controller: ctrl,
        decoration: InputDecoration(hintText: hint, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
      ),
    ]);
  }

  Widget _buildGenerateButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity, height: 60,
        child: ElevatedButton(
          onPressed: () => setState(() => _isGenerating = true),
          style: ElevatedButton.styleFrom(backgroundColor: darkMocha, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
          child: _isGenerating ? const CircularProgressIndicator(color: Colors.white) : const Text("START AI RECONSTRUCTION", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        ),
      ),
    );
  }

  // --- RE-IMPLEMENTED BOTTOM NAV FROM IMAGE ---
  Widget _buildConsistentBottomNav(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      elevation: 20,
      child: SizedBox(
        height: 65,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.grid_view, "SIZE", () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ResizerToolScreen()))),
            _navItem(Icons.palette_outlined, "COLOR", () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const RecolorToolScreen()))),
            _navItem(Icons.auto_fix_high, "AI DESIGN", null, isActive: true),
            _navItem(Icons.engineering_outlined, "VENDOR", () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const VendorPage()))),
            _navItem(Icons.view_in_ar, "AR VIEW", () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ArVrPage()))),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, VoidCallback? onTap, {bool isActive = false}) {
    return InkWell(
      onTap: onTap,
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

  Widget _buildCartAction() {
    return Stack(children: [
      IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage())), icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black)),
      if (cartItemsCount > 0) Positioned(right: 8, top: 8, child: CircleAvatar(radius: 7, backgroundColor: solidSage, child: Text('$cartItemsCount', style: const TextStyle(color: Colors.white, fontSize: 8)))),
    ]);
  }
}