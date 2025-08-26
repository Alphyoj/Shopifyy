import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/cart_item.dart';
import '../services/local_storage.dart';

class CartController extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);

  double get total => _items.fold(0, (sum, i) => sum + i.price * i.qty);

  void loadFromStorage() {
    final box = Hive.box(LocalStorage.cartBox);
    _items
      ..clear()
      ..addAll(box.values.cast<CartItem>());
    notifyListeners();
  }

  void _persist() {
    final box = Hive.box(LocalStorage.cartBox);
    box.clear();
    for (var i = 0; i < _items.length; i++) {
      box.put(i, _items[i]);
    }
  }

  void add(CartItem item) {
    final idx = _items.indexWhere((e) => e.productId == item.productId);
    if (idx >= 0) {
      _items[idx].qty += item.qty;
    } else {
      _items.add(item);
    }
    _persist();
    notifyListeners();
  }

  void remove(int productId) {
    _items.removeWhere((e) => e.productId == productId);
    _persist();
    notifyListeners();
  }

  void setQty(int productId, int qty) {
    final idx = _items.indexWhere((e) => e.productId == productId);
    if (idx >= 0) {
      _items[idx].qty = qty.clamp(1, 999);
      _persist();
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    _persist();
    notifyListeners();
  }
}
