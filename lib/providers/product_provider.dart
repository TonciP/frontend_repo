import 'dart:async';
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../service/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Product> _products = [];
  bool _isLoading = false;
  Timer? _debounce;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _products = await _apiService.getProducts();
    } catch (e) {
      // Aquí podrías manejar el error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      _isLoading = true;
      notifyListeners();
      _products = await _apiService.searchProducts(query);
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<bool> updatePrice(int id, double newPrice) async {
    final success = await _apiService.updatePrice(id, newPrice);
    if (success) {
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index].price = newPrice;
        notifyListeners();
      }
    }
    return success;
  }
}
