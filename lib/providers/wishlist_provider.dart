import 'package:flutter/material.dart';
import '../models/wishlist_item.dart';

class WishlistProvider with ChangeNotifier {
  final List<WishlistItem> _items = [];

  List<WishlistItem> get items => _items;

  void toggleWishlist(WishlistItem item) {
    final index = _items.indexWhere((i) => i.id == item.id);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  bool isInWishlist(String productId) {
    return _items.any((item) => item.id == productId);
  }
}
