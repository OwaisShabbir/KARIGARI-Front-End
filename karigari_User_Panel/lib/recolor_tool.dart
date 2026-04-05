import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

// In page names ko apni files se verify karlein
import 'cart_model.dart';
import 'resizer_tool.dart';
import 'ai_design_page.dart'; 
import 'vendor_page.dart';
import 'ar_vr_page.dart';

class RecolorToolScreen extends StatefulWidget {
  const RecolorToolScreen({super.key});

  @override
  State<RecolorToolScreen> createState() => _RecolorToolScreenState();
}

class _RecolorToolScreenState extends State<RecolorToolScreen> {
  final ImagePicker _picker = ImagePicker();
  Uint8List? _originalBytes;
  Uint8List? _displayBytes;

  List<Color> _sourcePalette = [];
  int? _selectedSourceIndex;
  Color _targetColor = const Color(0xFFABC270);
  bool _isProcessing = false;

  // Global variables se cart count lena (Cart model mein globalCartList hona zaroori hai)
  int get cartItemsCount => globalCartList.length;

  // Karigari Theme Colors
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // --- Logic: Color Extraction ---
  Future<void> _extractTrueColors(Uint8List bytes) async {
    setState(() => _isProcessing = true);
    final result = await compute(_findDominantColors, bytes);
    setState(() {
      _sourcePalette = result;
      _isProcessing = false;
    });
  }

  static List<Color> _findDominantColors(Uint8List bytes) {
    img.Image? image = img.decodeImage(bytes);
    if (image == null) return [];

    Map<int, int> colorCounts = {};
    for (int y = 0; y < image.height; y += 15) { 
      for (int x = 0; x < image.width; x += 15) {
        var p = image.getPixel(x, y);
        if (p.a > 150) {
          int r = p.r.toInt();
          int g = p.g.toInt();
          int b = p.b.toInt();
          int hex = (r << 16) | (g << 8) | b;
          colorCounts[hex] = (colorCounts[hex] ?? 0) + 1;
        }
      }
    }
    var sortedEntries = colorCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    List<Color> uniquePalette = [];
    for (var entry in sortedEntries) {
      Color c = Color(entry.key | 0xFF000000);
      bool isSimilar = uniquePalette.any((existing) =>
          (existing.red - c.red).abs() < 40 &&
          (existing.green - c.green).abs() < 40 &&
          (existing.blue - c.blue).abs() < 40);
      if (!isSimilar) uniquePalette.add(c);
      if (uniquePalette.length >= 7) break;
    }
    return uniquePalette;
  }

  // --- Logic: Image Processing ---
  Future<void> _swapColors() async {
    if (_originalBytes == null || _selectedSourceIndex == null) return;
    setState(() => _isProcessing = true);

    final result = await compute(_processImageSwap, {
      'bytes': _originalBytes!,
      'from': _sourcePalette[_selectedSourceIndex!],
      'to': _targetColor,
    });

    setState(() {
      _displayBytes = result;
      _isProcessing = false;
    });
  }

  static Uint8List _processImageSwap(Map<String, dynamic> data) {
    img.Image? image = img.decodeImage(data['bytes']);
    if (image == null) return data['bytes'];

    Color from = data['from'];
    Color to = data['to'];

    for (var pixel in image) {
      double rDist = (pixel.r.toDouble() - from.red.toDouble()).abs();
      double gDist = (pixel.g.toDouble() - from.green.toDouble()).abs();
      double bDist = (pixel.b.toDouble() - from.blue.toDouble()).abs();

      if (rDist + gDist + bDist < 120) { 
        double currentBrightness = (pixel.r.toDouble() + pixel.g.toDouble() + pixel.b.toDouble());
        double originalBrightness = (from.red.toDouble() + from.green.toDouble() + from.blue.toDouble() + 1.0);
        double factor = currentBrightness / originalBrightness;

        pixel.r = (to.red.toDouble() * factor).clamp(0, 255).toInt();
        pixel.g = (to.green.toDouble() * factor).clamp(0, 255).toInt();
        pixel.b = (to.blue.toDouble() * factor).clamp(0, 255).toInt();
      }
    }
    return Uint8List.fromList(img.encodePng(image));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        title: const Text("KARIGARI RECOLOR", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageCard(),
            if (_isProcessing) const LinearProgressIndicator(color: solidSage),
            const SizedBox(height: 30),
            _buildSectionTitle("1. SELECT DESIGN COLOR"),
            _buildSourcePalette(),
            const SizedBox(height: 30),
            _buildSectionTitle("2. SELECT NEW TARGET COLOR"),
            _buildTargetPalette(),
            const SizedBox(height: 40),
            _buildMainButton(),
          ],
        ),
      ),
      bottomNavigationBar: _buildConsistentBottomNav(context),
    );
  }

  Widget _buildImageCard() {
    return Container(
      height: 320, width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1))
      ),
      child: _displayBytes != null
          ? ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.memory(_displayBytes!, fit: BoxFit.contain))
          : InkWell(
              onTap: _pickImage,
              child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.add_photo_alternate_outlined, size: 50, color: solidSage),
                Text("Upload Design", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))
              ]),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1.1));
  }

  Widget _buildSourcePalette() {
    return Wrap(
      spacing: 12, runSpacing: 12,
      children: _sourcePalette.asMap().entries.map((e) => GestureDetector(
        onTap: () => setState(() => _selectedSourceIndex = e.key),
        child: Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _selectedSourceIndex == e.key ? Colors.black : Colors.transparent, width: 2.5)
          ),
          child: CircleAvatar(backgroundColor: e.value, radius: 20),
        ),
      )).toList(),
    );
  }

  Widget _buildTargetPalette() {
    List<Color> options = [Colors.red, Colors.blue, Colors.black, Colors.white, Colors.brown, Colors.teal];
    return Wrap(
      spacing: 12, runSpacing: 12,
      children: [
        ...options.map((c) => GestureDetector(
          onTap: () => setState(() => _targetColor = c),
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _targetColor == c ? solidSage : Colors.transparent, width: 2.5)
            ),
            child: CircleAvatar(backgroundColor: c, radius: 20),
          ),
        )),
        _buildRainbowEyedropper(),
      ],
    );
  }

  Widget _buildRainbowEyedropper() {
    return GestureDetector(
      onTap: _showColorPicker,
      child: Container(
        width: 48, height: 48,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: SweepGradient(colors: [Colors.red, Colors.yellow, Colors.green, Colors.blue, Colors.red])
        ),
        child: const Icon(Icons.colorize, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildMainButton() {
    return SizedBox(
      width: double.infinity, height: 60,
      child: ElevatedButton(
        onPressed: _isProcessing ? null : _swapColors,
        style: ElevatedButton.styleFrom(
          backgroundColor: darkMocha,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
        ),
        child: _isProcessing 
          ? const CircularProgressIndicator(color: Colors.white) 
          : const Text("APPLY COLOR SWAP", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
            _navItem(Icons.palette_outlined, "COLOR", null, isActive: true),
            _navItem(Icons.auto_fix_high, "AI DESIGN", () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AiDesignPage()))),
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

  void _showColorPicker() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: _targetColor,
            onColorChanged: (c) => setState(() => _targetColor = c)
          )
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("DONE"))],
      ),
    );
  }

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      final bytes = await file.readAsBytes();
      setState(() {
        _originalBytes = bytes;
        _displayBytes = bytes;
        _selectedSourceIndex = null;
      });
      _extractTrueColors(bytes);
    }
  }
}