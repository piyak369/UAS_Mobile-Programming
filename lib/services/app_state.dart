import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/user_profile.dart';
import 'notification_service.dart';

class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  late SharedPreferences _prefs;
  final List<Product> favorites = [];
  final List<CartItem> cart = [];
  final List<Order> orders = [];
  UserProfile profile = const UserProfile();
  bool notificationsOn = true;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    notificationsOn = _prefs.getBool('notificationsOn') ?? true;
    NotificationService.enabled = notificationsOn;

    final favRaw = _prefs.getString('favorites');
    if (favRaw != null) {
      favorites.addAll((jsonDecode(favRaw) as List)
          .map((e) => Product.fromJson(e as Map<String, dynamic>)));
    }

    final cartRaw = _prefs.getString('cart');
    if (cartRaw != null) {
      cart.addAll((jsonDecode(cartRaw) as List)
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>)));
    }

    final profileRaw = _prefs.getString('profile');
    if (profileRaw != null) {
      profile = UserProfile.fromJson(
          jsonDecode(profileRaw) as Map<String, dynamic>);
    }

    final ordersRaw = _prefs.getString('orders');
    if (ordersRaw != null) {
      orders.addAll((jsonDecode(ordersRaw) as List)
          .map((e) => Order.fromJson(e as Map<String, dynamic>)));
    }
  }

  Future<void> _save() async {
    await _prefs.setString(
        'favorites', jsonEncode(favorites.map((e) => e.toJson()).toList()));
    await _prefs.setString(
        'cart', jsonEncode(cart.map((e) => e.toJson()).toList()));
    await _prefs.setString('profile', jsonEncode(profile.toJson()));
    await _prefs.setString(
        'orders', jsonEncode(orders.map((e) => e.toJson()).toList()));
  }

  bool isFavorite(int id) => favorites.any((p) => p.id == id);

  bool toggleFavorite(Product p) {
    final exists = isFavorite(p.id);
    if (exists) {
      favorites.removeWhere((f) => f.id == p.id);
    } else {
      favorites.add(p);
    }
    _save();
    notifyListeners();
    return !exists;
  }

  void addToCart(Product p) {
    final i = cart.indexWhere((c) => c.product.id == p.id);
    if (i == -1) {
      cart.add(CartItem(product: p));
    } else {
      cart[i].quantity++;
    }
    _save();
    notifyListeners();
  }

  void changeQuantity(CartItem item, int delta) {
    item.quantity += delta;
    if (item.quantity <= 0) cart.remove(item);
    _save();
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    cart.remove(item);
    _save();
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    _save();
    notifyListeners();
  }

  int get cartCount => cart.fold(0, (sum, c) => sum + c.quantity);
  double get cartTotal => cart.fold(0.0, (sum, c) => sum + c.subtotal);

  Future<void> updateProfile(UserProfile p) async {
    profile = p;
    await _save();
    notifyListeners();
  }

  Order checkout() {
    final now = DateTime.now();
    final number = (orders.length + 1).toString().padLeft(4, '0');

    final order = Order(
      id: 'INV-${DateFormat('yyyyMMdd').format(now)}-$number',
      date: now,
      customerName: profile.name,
      customerEmail: profile.email,
      customerPhone: profile.phone,
      customerAddress: profile.address,
      items: cart
          .map((c) => CartItem(product: c.product, quantity: c.quantity))
          .toList(),
    );

    orders.insert(0, order);
    cart.clear();
    _save();
    notifyListeners();
    return order;
  }

  Future<void> setNotifications(bool value) async {
    notificationsOn = value;
    NotificationService.enabled = value;
    await _prefs.setBool('notificationsOn', value);
    notifyListeners();
  }
}
