// import 'package:bio_arable_organix/style/color.dart';
// import 'package:bio_arable_organix/widgets/app_drawer.dart';
// import 'package:flutter/material.dart';
// import '../models/product.dart';
// import '../widgets/product_card.dart';
// import 'cart_screen.dart';
//
// class HomeScreen extends StatelessWidget {
//
//   final List<Product> products = [
//     Product(
//       id: '1',
//       title: 'Organic Apple',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 2.99,
//       category: '0',
//
//     ),
//     Product(
//       id: '2',
//       title: 'Fresh Banana',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 1.49,
//       category: '8',
//     ),
//     Product(
//       id: '3',
//       title: 'Pure Honey',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 6.99,
//       category: '7',
//     ),
//     Product(
//       id: '4',
//       title: 'Pure Honey',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 6.99,
//       category: 'yash',
//     ),
//     Product(
//       id: '5',
//       title: 'Pure Honey',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 6.99,
//       category: 'Vegetables',
//     ),
//     Product(
//       id: '6',
//       title: 'Pure Honey',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 6.99,
//       category: 'Grains',
//     ),
//     Product(
//       id: '7',
//       title: 'Pure Honey',
//       imageUrl: 'assets/logo/bioarable_logo.png',
//       description: 'Fresh and juicy organic apples.',
//       price: 6.99,
//       category: 'Fruits',
//     ),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     var color;
//     return Scaffold(
//       drawer: AppDrawer(),
//       appBar: AppBar(
//         backgroundColor:AppColors.primaryColor,
//         centerTitle: true,
//           // leading: Padding(
//           //   padding: const EdgeInsets.all(8.0),
//           //   child: CircleAvatar(
//           //     radius: 20,
//           //     backgroundImage: AssetImage('assets/logo/bioarable_logo.png',),
//           //   ),
//           // ),
//         title: Row(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: CircleAvatar(
//                 radius: 20,
//                 backgroundImage: AssetImage('assets/logo/bioarable_logo.png'),
//               ),
//             ),
//             SizedBox(width: 8), // थोड़ा gap logo और text के बीच
//             Text(
//               'Bio Arable Organix',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.w900,
//                 fontSize: 18,
//               ),
//             ),
//           ],
//         ),
//
//         actions: [
//           IconButton(
//             icon: Icon(Icons.shopping_cart,color: Colors.white,),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => CartScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(10),
//         itemCount: products.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 3,
//           childAspectRatio: 3 / 4,
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//         ),
//         itemBuilder: (ctx, i) => ProductCard(product: products[i]),
//       ),
//     );
//   }
// }


import 'package:bio_arable_organix/style/color.dart';
import 'package:bio_arable_organix/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/products_provider.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  RangeValues _priceRange = RangeValues(0, 1000);

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final products = productsProvider.filteredProducts;

    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/logo/bioarable_logo.png'),
              ),
            ),
            SizedBox(width: 8),
            Text(
              'Bio Arable Organix',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search products...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              ),
              onChanged: (value) {
                productsProvider.updateSearchQuery(value);
              },
            ),
            SizedBox(height: 10),

            // Category Dropdown
            Row(
              children: [
                Text('Category:  '),
                SizedBox(width: 10),
                // home_screen.dart

                DropdownButton<String>(
                  value: productsProvider.selectedCategory,
                  items: productsProvider.categories
                      .map((cat) => DropdownMenuItem(
                    child: Text(cat),
                    value: cat,
                  ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      productsProvider.updateCategory(value);
                    }
                  },
                ),

// Sort Dropdown:

                DropdownButton<String>(
                  value: productsProvider.sortOption,
                  items: [
                    DropdownMenuItem(child: Text('None'), value: 'None'),
                    DropdownMenuItem(child: Text('Price: Low to High'), value: 'PriceLowToHigh'),
                    DropdownMenuItem(child: Text('Price: High to Low'), value: 'PriceHighToLow'),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      productsProvider.updateSortOption(value);
                    }
                  },
                ),

              ],
            ),

            SizedBox(height: 10),

            // Price Range Slider
            Row(
              children: [
                Text('Price Range: ₹${_priceRange.start.toInt()} - ₹${_priceRange.end.toInt()}'),
              ],
            ),
            RangeSlider(
              min: 0,
              max: 1000,
              divisions: 60,
              labels: RangeLabels(
                '₹${_priceRange.start.toInt()}',
                '₹${_priceRange.end.toInt()}',
              ),
              values: _priceRange,
              onChanged: (values) {
                setState(() {
                  _priceRange = values;
                });
                productsProvider.updatePriceRange(values.start, values.end);
              },
            ),

            SizedBox(height: 10),

            // Product Grid
            Expanded(
              child: products.isEmpty
                  ? Center(child: Text('No products found.'))
                  : GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 3 / 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (ctx, i) => ProductCard(product: products[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
