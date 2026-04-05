class CartItem {
  final String title;
  final String vendor;
  final String tag;
  final String detail;
  final String imageUrl;
  final double price;
  int quantity; // Final nahi hona chahiye taake update ho sakay
  bool isSelected; // New parameter for Checkbox/Tick-mark logic

  CartItem({
    required this.title,
    required this.vendor,
    required this.tag,
    required this.detail,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
    this.isSelected = true, // By default item select hoga
  });
}

// Global lists for the entire app
List<CartItem> globalCartList = [];
List<CartItem> globalOrderHistory = [];
List<CartItem> globalFavoriteList = [];