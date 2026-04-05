import 'package:flutter/foundation.dart'; // kIsWeb aur Uint8List ke liye
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'cart_page.dart';

class ResizerToolScreen extends StatefulWidget {
  const ResizerToolScreen({super.key});

  @override
  State<ResizerToolScreen> createState() => _ResizerToolScreenState();
}

class _ResizerToolScreenState extends State<ResizerToolScreen> {
  final TextEditingController _sizeController = TextEditingController();
  final TextEditingController _qualityController = TextEditingController();

  bool _isProcessing = false;
  Uint8List? _selectedImageBytes; // Memory bytes for cross-platform support
  final ImagePicker _picker = ImagePicker();

  // --- Theme Colors ---
  static const Color solidSage = Color(0xFFABC270);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // --- Logic: Pick Image as Bytes ---
  Future<void> _pickDesign() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
      );

      if (pickedFile != null) {
        final Uint8List bytes = await pickedFile.readAsBytes();
        setState(() {
          _selectedImageBytes = bytes;
        });
      }
    } catch (e) {
      debugPrint("Selection Error: $e");
      _showSnackBar("Error selecting image", Colors.redAccent);
    }
  }

  void _applyChanges() {
    if (_selectedImageBytes == null || _sizeController.text.isEmpty) {
      _showSnackBar("Please upload a design and enter dimensions", Colors.redAccent);
      return;
    }

    setState(() => _isProcessing = true);

    // Simulation: Resizing logic
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _isProcessing = false);
      _showSuccessDialog();
    });
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Success!", style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold)),
        content: const Text("Your design has been resized and optimized for weaving simulation."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("DONE", style: TextStyle(color: solidSage, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String msg, Color bg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: bg),
    );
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
        title: const Text('Size Changer',
            style: TextStyle(color: darkMocha, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage())),
            icon: const Icon(Icons.shopping_bag_outlined, color: darkMocha),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Resizer Tool",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: darkMocha)),
            const Text("Adjust textile dimensions and weave density",
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
            const SizedBox(height: 30),

            // --- UNIVERSAL IMAGE UPLOAD BOX ---
            GestureDetector(
              onTap: _pickDesign,
              child: Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: _selectedImageBytes != null ? solidSage : Colors.grey.withOpacity(0.2),
                    width: 2,
                  ),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15)],
                ),
                child: _selectedImageBytes != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(23),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.memory(_selectedImageBytes!, fit: BoxFit.cover),
                      Container(color: Colors.black12),
                      const Center(child: Icon(Icons.check_circle, color: Colors.white, size: 50)),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Row(
                          children: [
                            _actionCircle(Icons.edit, solidSage, _pickDesign),
                            const SizedBox(width: 8),
                            _actionCircle(Icons.delete_outline, Colors.redAccent, () {
                              setState(() => _selectedImageBytes = null);
                            }),
                          ],
                        ),
                      )
                    ],
                  ),
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(color: softCream, shape: BoxShape.circle),
                      child: const Icon(Icons.add_photo_alternate_outlined, color: solidSage, size: 40),
                    ),
                    const SizedBox(height: 16),
                    const Text("Select Design from Device",
                        style: TextStyle(fontWeight: FontWeight.bold, color: darkMocha)),
                    const Text("Supports JPG, PNG up to 10MB", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- Input Fields ---
            Row(
              children: [
                Expanded(child: _buildField("SIZE (FOOTS)", "e.g. 10x12", _sizeController, Icons.square_foot)),
                const SizedBox(width: 16),
                Expanded(child: _buildField("QUALITY", "e.g. 32x32", _qualityController, Icons.grid_goldenratio)),
              ],
            ),

            const SizedBox(height: 40),

            // --- Apply Button ---
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _applyChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkMocha,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 0,
                ),
                child: _isProcessing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("GENERATE SIMULATION",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
              ),
            ),

            const SizedBox(height: 30),
            _buildTechnicalTip(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _actionCircle(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.white,
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController ctrl, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: darkMocha, letterSpacing: 0.5)),
        const SizedBox(height: 8),
        TextField(
          controller: ctrl,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 18, color: solidSage),
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.withOpacity(0.1))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: solidSage)),
          ),
        ),
      ],
    );
  }

  Widget _buildTechnicalTip() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: solidSage.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: solidSage.withOpacity(0.2))
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.tips_and_updates_rounded, color: solidSage, size: 24),
          SizedBox(width: 15),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("TECHNICAL TIP", style: TextStyle(fontWeight: FontWeight.w900, color: solidSage, fontSize: 12)),
              SizedBox(height: 4),
              Text("Thread count (Quality) directly affects the weave quality. For carpets, we recommend a minimum density of 32x32.",
                  style: TextStyle(fontSize: 12, color: Colors.blueGrey, height: 1.4)),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.grid_view_rounded, "SIZE", isActive: true),
              _navItem(Icons.palette_outlined, "COLOR"),
              _navItem(Icons.auto_fix_high, "AI DESIGN"),
              _navItem(Icons.engineering_outlined, "VENDOR"),
              _navItem(Icons.view_in_ar, "AR VIEW"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, {bool isActive = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? solidSage : Colors.grey[400], size: 22),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? solidSage : Colors.grey[400], fontSize: 9, fontWeight: isActive ? FontWeight.w900 : FontWeight.normal)),
      ],
    );
  }
}