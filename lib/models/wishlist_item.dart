import 'package:bio_arable_organix/models/product.dart';

class WishlistItem {
  final String id;
  final String title;
  final String imageUrl;
  final double price;
  final Product? product;

  WishlistItem( {
    this.product,
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
  });


}
