import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shopping_cart/models/cart_item.dart';
import 'package:shopping_cart/models/user_data.dart';
import 'package:shopping_cart/services/auth_service.dart';
import 'package:shopping_cart/services/cart_service.dart';
import 'package:shopping_cart/services/product_service.dart';

class AppProvider extends ChangeNotifier {
  late Stream<List<Map<String, dynamic>>> _productStream;

  User? _currentUser;
  StreamSubscription<User?>? _authStateSubscription;
  final AuthService _authService = AuthService();

  Stream<List<Map<String, dynamic>>> get productStream => _productStream;

  Stream<List<CartItem>> get cartItemStream =>
      _currentUser != null ? CartService().getCartItems() : Stream.value([]);

  Stream<int> get cartCountStream =>
      _currentUser != null ? CartService().getCartCount() : Stream.value(0);

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  UserData? _currentUserData;
  UserData? get currentUserData => _currentUserData;

  AppProvider() {
    _productStream = ProductService().getProducts();

    _authStateSubscription = FirebaseAuth.instance.authStateChanges().listen((
      user,
    ) async {
      _currentUser = user;
      if (user != null) {
        _currentUserData = await _authService.getUserData(user.uid);
      } else {
        _currentUserData = null;
      }
      notifyListeners();
    });
  }

  Future<bool> login(String email, String password) async {
    try {
      User? user = await _authService.loginUser(email, password);
      if (user != null) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register(String email, String password) async {
    try {
      User? user = await _authService.registerUser(email, password);
      if (user != null) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logOut();
  }

  @override
  void dispose() {
    _authStateSubscription?.cancel();
    super.dispose();
  }
}
