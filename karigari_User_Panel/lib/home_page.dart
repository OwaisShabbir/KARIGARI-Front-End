import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

// Tools aur Pages ke imports
import 'resizer_tool.dart';
import 'recolor_tool.dart';
import 'vendor_page.dart';
import 'ar_vr_page.dart';
import 'ai_design_page.dart';
import 'cart_page.dart';
import 'cart_model.dart';
import 'user_profile_page.dart';
import 'design_search.dart';
import 'order_history_page.dart';
import 'saved_designs_page.dart';
import 'promo_code_page.dart';

class KarigariHomeScreen extends StatefulWidget {
  const KarigariHomeScreen({super.key});

  @override
  State<KarigariHomeScreen> createState() => _KarigariHomeScreenState();
}

class _KarigariHomeScreenState extends State<KarigariHomeScreen>
    with TickerProviderStateMixin {
  // --- Color Palette ---
  static const Color solidSage = Color(0xFFABC270);
  static const Color sunsetOrange = Color(0xFFFDA769);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  // --- Logic Variables ---
  late Timer _flashSaleTimer;
  late Timer _designerTimer;
  late AnimationController _blinkController;
  Duration _duration = const Duration(hours: 02, minutes: 45, seconds: 12);
  int _liveDesigners = 80;

  final List<Map<String, dynamic>> products = [
    {
      "title": "Classic Persian",
      "price": 150.0,
      "image": "assets/1.png",
      "vendor": "Karigari Official",
    },
    {
      "title": "Royal Azure",
      "price": 85.0,
      "image": "assets/2.png",
      "vendor": "Elite Weaves",
    },
    {
      "title": "Sky Mandala",
      "price": 65.0,
      "image": "assets/3.png",
      "vendor": "Artisan Hub",
    },
    {
      "title": "Abstract Mist",
      "price": 45.0,
      "image": "assets/4.png",
      "vendor": "Modern Decor",
    },
  ];

  final List<Map<String, dynamic>> hotSellingProducts = [
    {
      "title": "Lux Golden",
      "price": 200.0,
      "image": "assets/5.png",
      "vendor": "Karigari Premium",
    },
    {
      "title": "Vintage Rose",
      "price": 120.0,
      "image": "assets/6.png",
      "vendor": "Artisan Hub",
    },
    {
      "title": "Mystic Grey",
      "price": 95.0,
      "image": "assets/7.png",
      "vendor": "Elite Weaves",
    },
    {
      "title": "Desert Sand",
      "price": 75.0,
      "image": "assets/8.png",
      "vendor": "Modern Decor",
    },
  ];

  @override
  void initState() {
    super.initState();

    _flashSaleTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_duration.inSeconds > 0) {
            _duration -= const Duration(seconds: 1);
          }
        });
      }
    });

    _designerTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted) {
        setState(() {
          _liveDesigners += Random().nextInt(5) - 2;
        });
      }
    });

    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _flashSaleTimer.cancel();
    _designerTimer.cancel();
    _blinkController.dispose();
    super.dispose();
  }

  // --- FIXED: Function to add to cart with correct parameters ---
  void _addToCart(Map<String, dynamic> product) {
    setState(() {
      globalCartList.add(
        CartItem(
          title: product['title'],
          price: product['price'],
          imageUrl:
              product['image'], // Corrected from 'imagePath' to 'imageUrl'
          vendor: product['vendor'] ?? "Karigari Official",
          tag: "Trending", // Providing required tag
          detail: "Premium Quality Home Textile", // Providing required detail
          quantity: 1, // Initializing quantity
          isSelected: true, // Initializing selection
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${product['title']} added to cart!"),
        duration: const Duration(seconds: 1),
        backgroundColor: solidSage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: false,
        title: const Text(
          'KARIGARI',
          style: TextStyle(
            color: darkMocha,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: darkMocha),
            onPressed: () =>
                showSearch(context: context, delegate: DesignSearchDelegate()),
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: darkMocha),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SavedDesignsPage()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.history, color: darkMocha),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const OrderHistoryPage()),
            ),
          ),
          _buildCartBadge(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserHeader(),
            _buildLiveWidget(),
            _buildFlashDealCard(),
            _buildSectionHeader("Categories"),
            _buildCategoryRow(),
            _buildSectionHeader("Trending Patterns", showViewAll: true),
            _buildTrendingSlider(),
            _buildSectionHeader("Our Hot Selling Designs"),
            _buildMarketplaceGrid(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildCartBadge() {
    return Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, color: darkMocha),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CartPage()),
          ).then((value) => setState(() {})),
        ),
        if (globalCartList.isNotEmpty)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
              child: Text(
                '${globalCartList.length}',
                style: const TextStyle(color: Colors.white, fontSize: 8),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUserHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome back,",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(
                "Owais Shabbir",
                style: TextStyle(
                  color: darkMocha,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const UserProfilePage()),
            ),
            child: CircleAvatar(
              radius: 25,
              backgroundColor: solidSage.withOpacity(0.2),
              child: const Icon(Icons.person, color: darkMocha),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveWidget() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 5, 16, 5),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: solidSage.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: solidSage.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: _blinkController,
            child: const Icon(Icons.circle, color: Colors.green, size: 10),
          ),
          const SizedBox(width: 8),
          Text(
            "$_liveDesigners designers are currently creating",
            style: const TextStyle(
              color: darkMocha,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlashDealCard() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        // Navigation lagayi gayi hai PromoCodePage par
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PromoCodePage()),
          );
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: sunsetOrange, // Aapka sunsetOrange color (0xFFFDA769)
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: sunsetOrange.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Flash Sale",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _timerUnit(twoDigits(_duration.inHours)),
                        const Text(
                          " : ",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _timerUnit(
                          twoDigits(_duration.inMinutes.remainder(60)),
                        ),
                        const Text(
                          " : ",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _timerUnit(
                          twoDigits(_duration.inSeconds.remainder(60)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Click to view all offers",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              // Right side icon
              const Icon(Icons.bolt_rounded, color: Colors.white, size: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _timerUnit(String val) {
    return Container(
      margin: const EdgeInsets.only(right: 5),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        val,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCategoryRow() {
    return SizedBox(
      height: 105,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16),
        children: [
          _catIcon("Rugs", Icons.grid_view_rounded),
          _catIcon("Curtains", Icons.sensor_window_outlined),
          _catIcon("Bed Sheets", Icons.bed_outlined),
          _catIcon("Prayer Mats", Icons.castle_outlined),
          _catIcon("Wall Frames", Icons.wallpaper_outlined),
        ],
      ),
    );
  }

  Widget _catIcon(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: solidSage.withOpacity(0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: solidSage, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: darkMocha,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketplaceGrid() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      // Yahan hotSellingProducts list ki length use ho rahi hai
      itemCount: hotSellingProducts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        // Yahan item hotSellingProducts list se uthaya ja raha hai
        final item = hotSellingProducts[index];

        // Check if item is already in favorites
        bool isFavorite = globalFavoriteList.any(
          (fav) => fav.title == item['title'],
        );

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Section with Heart Icon
              Expanded(
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: Image.asset(
                        item["image"],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isFavorite) {
                              globalFavoriteList.removeWhere(
                                (fav) => fav.title == item['title'],
                              );
                            } else {
                              globalFavoriteList.add(
                                CartItem(
                                  title: item['title'],
                                  price: item['price'],
                                  imageUrl: item['image'],
                                  vendor: item['vendor'],
                                  tag: "Saved",
                                  detail: "Premium Design",
                                ),
                              );
                            }
                          });
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          radius: 14,
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : darkMocha,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Text & Cart Section
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["title"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: darkMocha,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${item["price"]}",
                          style: const TextStyle(
                            color: solidSage,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _addToCart(item),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: darkMocha,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTrendingSlider() {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16),
        itemCount: 4,
        itemBuilder: (context, index) => Container(
          width: 130,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: AssetImage(products[index]["image"]),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {bool showViewAll = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: darkMocha,
            ),
          ),
          if (showViewAll)
            const Text(
              "See All",
              style: TextStyle(
                color: solidSage,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(
              Icons.photo_size_select_large,
              "Size",
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ResizerToolScreen(),
                ),
              ),
            ),
            _navItem(
              Icons.palette,
              "Recolor",
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RecolorToolScreen(),
                ),
              ),
            ),
            _navItem(
              Icons.auto_awesome,
              "AI Design",
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AiDesignPage()),
              ),
            ),
            _navItem(
              Icons.storefront,
              "Vendors",
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const VendorPage()),
              ),
            ),
            _navItem(
              Icons.view_in_ar,
              "AR View",
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ArVrPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: darkMocha),
          Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
