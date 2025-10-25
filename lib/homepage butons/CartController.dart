import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/category_data.dart';

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[].obs;
  var searchQuery = ''.obs; // Reactive search query
  var searchResults = <Map<String, String>>[].obs; // Reactive search results
  var orderHistory = <Map<String, dynamic>>[].obs; // Reactive order history

  @override
  void onInit() {
    super.onInit();
    _loadOrderHistory(); // Load history on initialization
    ever(searchQuery, (_) => _filterSearchResults());
  }

  // Update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  // Clear search
  void clearSearch() {
    searchQuery.value = '';
    searchResults.clear();
  }

  // Filter medicines across all categories
  void _filterSearchResults() {
    if (searchQuery.value.isEmpty) {
      searchResults.clear();
      return;
    }

    List<Map<String, String>> results = [];
    categoryData.forEach((category, medicines) {
      results.addAll(medicines.where((medicine) =>
          medicine['name']!.toLowerCase().contains(searchQuery.value.toLowerCase())));
    });
    searchResults.assignAll(results);
  }

  // Add to cart with price handling
  void addToCart(Map<String, String> product, int quantity, {bool useBoxPrice = false}) {
    double price = useBoxPrice
        ? (double.tryParse(product['boxPrice']?.replaceAll("₹", "").trim() ?? "0") ?? 0)
        : (double.tryParse(product['stripePrice']?.replaceAll("₹", "").trim() ?? "0") ?? 0);

    int index = cartItems.indexWhere((item) => item['name'] == product['name']);
    if (index != -1) {
      cartItems[index]['quantity'] += quantity;
      cartItems[index]['totalPrice'] = price * cartItems[index]['quantity'];
    } else {
      cartItems.add({
        'name': product['name'] ?? "",
        'imageUrl': product['imageUrl'] ?? "",
        'price': price.toString(),
        'boxPrice': product['boxPrice'] ?? "",
        'stripePrice': product['stripePrice'] ?? "",
        'suggestedTablets': product['suggestedTablets'] ?? "",
        'description': product['description'] ?? "",
        'sideEffects': product['sideEffects'] ?? "",
        'dose': product['dose'] ?? "",
        'quantity': quantity,
        'totalPrice': price * quantity,
      });
    }
    cartItems.refresh();
  }

  // Remove from cart
  void removeFromCart(Map<String, dynamic> product) {
    cartItems.removeWhere((item) => item['name'] == product['name']);
  }

  // Update quantity
  void updateQuantity(Map<String, dynamic> product, int newQuantity) {
    int index = cartItems.indexWhere((item) => item['name'] == product['name']);
    if (index != -1) {
      cartItems[index]['quantity'] = newQuantity;
      double price = double.tryParse(cartItems[index]['price'] ?? "0") ?? 0;
      cartItems[index]['totalPrice'] = price * newQuantity;
      cartItems.refresh();
    }
  }

  // Calculate total price
  double get totalPrice {
    return cartItems.fold(0, (sum, item) {
      double totalPrice = item['totalPrice'] is String
          ? double.tryParse(item['totalPrice']) ?? 0
          : item['totalPrice'] as double? ?? 0;
      return sum + totalPrice;
    });
  }

  // Clear cart for new order
  void clearCart() {
    cartItems.clear();
  }

  // Add order to history with user details
  void addToOrderHistory(Map<String, dynamic> order, Map<String, String> userDetails) {
    orderHistory.add({
      ...order,
      'userDetails': userDetails,
    });
    _saveOrderHistory();
  }

  // Load order history from SharedPreferences
  Future<void> _loadOrderHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getString('orderHistory');
    if (history != null) {
      final List<dynamic> decoded = jsonDecode(history);
      orderHistory.value = decoded.map((item) => Map<String, dynamic>.from(item)).toList();
    }
  }

  // Save order history to SharedPreferences
  Future<void> _saveOrderHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('orderHistory', jsonEncode(orderHistory.toList()));
  }
}