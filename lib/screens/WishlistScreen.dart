// // WishlistScreen.dart
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/wishlist_provider.dart';
//
// class WishlistScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final wishlist = Provider.of<WishlistProvider>(context).items;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('My Wishlist'),
//         backgroundColor: Colors.green,
//       ),
//       body: wishlist.isEmpty
//           ? Center(child: Text('No items in Wishlist'))
//           : ListView.builder(
//         itemCount: wishlist.length,
//         itemBuilder: (ctx, i) {
//           final item = wishlist[i];
//           return ListTile(
//             leading: Image.network(item.imageUrl, width: 50),
//             title: Text(item.title),
//             subtitle: Text('₹${item.price}'),
//             trailing: Icon(Icons.favorite, color: Colors.red),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:bio_arable_organix/models/order.dart';
import 'package:bio_arable_organix/screens/order_details_screen.dart';
import 'package:bio_arable_organix/screens/product_details_screen.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wishlist_provider.dart';
import '../models/wishlist_item.dart';

class WishlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wishlistItems = Provider.of<WishlistProvider>(context).items;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        title: Text('My Wishlist',style: TextStyle(color: Colors.white),),
        backgroundColor:AppColors.primaryColor,
      ),
//       body: wishlistItems.isEmpty
//           ? Center(
//         child: Text(
//           'Your wishlist is empty!',
//           style: TextStyle(fontSize: 18),
//         ),
//       )
//           : GridView.builder(
//         padding: const EdgeInsets.all(10),
//         itemCount: wishlistItems.length,
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // 2 items per row
//           childAspectRatio: 3 / 4,
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//         ),
//         itemBuilder: (ctx, index) {
//           final item = wishlistItems[index];
//           return WishlistItemCard(item: item);
//         },
//       ),
//     );
//   }
// }
//
// class WishlistItemCard extends StatelessWidget {
//   final WishlistItem item;
//
//   const WishlistItemCard({required this.item});
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 4,
//         child: InkWell(
//           onTap: () {
//
//             Navigator.of(context).push(
//               MaterialPageRoute(builder: (context) =>
//                   ProductDetailsScreen(product:item.product!), // Or however your data model works
//               ),
//             );
//           },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Expanded(
//             child: Image.asset(item.imageUrl, fit: BoxFit.cover),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               item.title,
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('₹${item.price}'),
//                 IconButton(
//                   icon: Icon(Icons.delete, color: Colors.red),
//                   onPressed: () {
//                     Provider.of<WishlistProvider>(context, listen: false)
//                         .toggleWishlist(item);
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//         )
//     );
//   }
// }

      body: wishlistItems.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border,
                size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              "No items in your wishlist",
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: wishlistItems.length,
        itemBuilder: (context, index) {
          final item = wishlistItems[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsScreen(
                    product: item.product!,
                  ),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(15),
                    ),
                    child: Image.asset(
                      item.product!.imageUrl,
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.product!.title,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "₹${item.product!.price}",
                            style: TextStyle(
                                fontSize: 14, color: AppColors.primaryColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      Provider.of<WishlistProvider>(context, listen: false).toggleWishlist(item);
                         },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}