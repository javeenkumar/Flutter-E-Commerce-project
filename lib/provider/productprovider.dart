import 'package:flutter/material.dart';
import '../models/ProductModel.dart';
import '../services/response.dart';

class ProductProvider with ChangeNotifier {
  bool _isloading = false;
  List<productModel> _products = [];
  String? _errorMessage;

  final ProductApi _api = ProductApi();

  List<productModel> get products => _products;
  bool get isloading => _isloading;
  String? get errorMessage => _errorMessage;

  void setloading(bool value) {
    _isloading = value;
    notifyListeners();
  }

  Future<void> fetchProducts() async {
    setloading(true);
    _errorMessage = null;
    try {
      _products = await _api.productresponse();
    } catch (e) {
      _errorMessage = e.toString();
      _products = [];
    }
    setloading(false);
  }
}
