import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductsProvider with ChangeNotifier {

  String get selectedCategory => _selectedCategory;

  String get sortOption => _sortOption;

  final List<Product> _allProducts = [
    Product(
      id: '1',
      title: 'Organic Apple',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy organic apples.',
      price: 6.99,
      category: 'Fruits',
    ),
    Product(
      id: '2',
      title: 'Fresh Banana',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy bananas.',
      price: 1.49,
      category: 'Fruits',
    ),
    Product(
      id: '3',
      title: 'Pure Honey',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Pure honey.',
      price: 6.99,
      category: 'Grocery',
    ),
    Product(
      id: '4',
      title: 'Organic Carrot',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh carrots.',
      price: 3.99,
      category: 'Vegetables',
    ),
    Product(
      id: '1',
      title: 'Organic Apple',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy organic apples.',
      price: 6.99,
      category: 'Fruits',
    ),
    Product(
      id: '2',
      title: 'Fresh Banana',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy bananas.',
      price: 1.49,
      category: 'Fruits',
    ),
    Product(
      id: '3',
      title: 'Pure Honey',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Pure honey.',
      price: 6.99,
      category: 'Grocery',
    ),
    Product(
      id: '4',
      title: 'Organic Carrot',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh carrots.',
      price: 3.99,
      category: 'Vegetables',
    ),
    Product(
      id: '1',
      title: 'Organic Apple',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy organic apples.',
      price: 6.99,
      category: 'Fruits',
    ),
    Product(
      id: '2',
      title: 'Fresh Banana',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy bananas.',
      price: 1.49,
      category: 'Fruits',
    ),
    Product(
      id: '3',
      title: 'Pure Honey',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Pure honey.',
      price: 6.99,
      category: 'Grocery',
    ),
    Product(
      id: '4',
      title: 'Organic Carrot',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh carrots.',
      price: 3.99,
      category: 'Vegetables',
    ),
    Product(
      id: '1',
      title: 'Organic Apple',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy organic apples.',
      price: 6.99,
      category: 'Fruits',
    ),
    Product(
      id: '2',
      title: 'Fresh Banana',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy bananas.',
      price: 1.49,
      category: 'Fruits',
    ),
    Product(
      id: '3',
      title: 'Pure Honey',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Pure honey.',
      price: 6.99,
      category: 'Grocery',
    ),
    Product(
      id: '4',
      title: 'Organic Carrot',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh carrots.',
      price: 3.99,
      category: 'Vegetables',
    ),
    Product(
      id: '1',
      title: 'Organic Apple',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy organic apples.',
      price: 6.99,
      category: 'Fruits',
    ),
    Product(
      id: '2',
      title: 'Fresh Banana',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh and juicy bananas.',
      price: 1.49,
      category: 'Fruits',
    ),
    Product(
      id: '3',
      title: 'Pure Honey',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Pure honey.',
      price: 6.99,
      category: 'Grocery',
    ),
    Product(
      id: '4',
      title: 'Organic Carrot',
      imageUrl: 'assets/logo/bioarable_logo.png',
      description: 'Fresh carrots.',
      price: 3.99,
      category: 'Vegetables',
    ),
    // Add more products as you like
  ];

  String _searchQuery = '';
  String _selectedCategory = 'All';
  double _minPrice = 0;
  double _maxPrice = 1000; // You can adjust this max price
  String _sortOption =
      'None'; // 'PriceLowToHigh', 'PriceHighToLow', 'Popularity'

  // Get all categories dynamically from products
  List<String> get categories {
    final cats = _allProducts.map((p) => p.category).toSet().toList();
    cats.insert(0, 'All'); // Add 'All' as first option
    return cats;
  }

  // Setters for filters
  void updateSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  void updateCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void updatePriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    notifyListeners();
  }

  void updateSortOption(String option) {
    _sortOption = option;
    notifyListeners();
  }

  // Get filtered products list
  List<Product> get filteredProducts {
    List<Product> filtered = _allProducts.where((p) {
      final matchSearch = p.title.toLowerCase().contains(_searchQuery);
      final matchCategory =
          _selectedCategory == 'All' || p.category == _selectedCategory;
      final matchPrice = p.price >= _minPrice && p.price <= _maxPrice;
      return matchSearch && matchCategory && matchPrice;
    }).toList();

    if (_sortOption == 'PriceLowToHigh') {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortOption == 'PriceHighToLow') {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    }
    // Popularity sorting can be added if you have that data

    return filtered;
  }
}
