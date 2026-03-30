import 'package:dz36mvvm/core/source/api_service.dart';
import 'package:dz36mvvm/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductViewModel extends ChangeNotifier {
  ProductViewModel({required this.apiService});

  final ApiService apiService;

  List<ProductModel> products = [];
  bool isLoading = false;
  String? error;

  Future<void> loadProducts() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      products = await apiService.fetchProducts();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
