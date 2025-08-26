import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

enum SortMode { none, priceLowHigh, priceHighLow }

class ProductController extends ChangeNotifier {
  List<Product> _all = [];
  List<Product> _visible = [];
  String _query = '';
  SortMode _sort = SortMode.none;
  bool _loading = false;
  String? _error;

  List<Product> get items => _visible;
  bool get loading => _loading;
  String? get error => _error;
  String get query => _query;
  SortMode get sort => _sort;

  Future<void> fetchProducts() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _all = await ApiService.getProducts();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void search(String q) {
    _query = q.trim();
    _applyFilters();
  }

  void setSort(SortMode mode) {
    _sort = mode;
    _applyFilters();
  }

  void _applyFilters() {
    _visible = _all.where((p) => p.title.toLowerCase().contains(_query.toLowerCase())).toList();
    switch (_sort) {
      case SortMode.priceLowHigh:
        _visible.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortMode.priceHighLow:
        _visible.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortMode.none:
        break;
    }
    notifyListeners();
  }
}
