import 'package:bio_arable_organix/screens/cart_screen.dart';
import 'package:bio_arable_organix/screens/checkout_screen.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;
  const ProductDetailsScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        centerTitle: true,
        backgroundColor:AppColors.primaryColor,
        title: Text(product.title,style:TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900
        ),),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart,color: Colors.white,),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartScreen()),
              );
            },
          )
        ],
      ),
      body: Column(
        children: [
          ClipRRect(

            child: Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: Offset(0, 4), // X-axis: 0, Y-axis: 4
                    ),
                  ],
                ),
                height: 200,width: 400,
                child: Image.asset(product.imageUrl, fit: BoxFit.cover,)),
          ),
          SizedBox(height: 10),
          Text('₹${product.price}', style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold)),
          SizedBox(height: 10),
          Text(product.description,style: TextStyle(fontWeight:FontWeight.bold,fontSize: 16),),
           SizedBox(
            height: 20,
           ),
          ElevatedButton(
            child: Text('Order now',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              backgroundColor:AppColors.primaryColor,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CheckoutScreen()),
              );
            },
          ),
          Spacer(),
          ElevatedButton.icon(
            onPressed: () {

              Provider.of<CartProvider>(context, listen: false).addItem(
                product.id,
                product.title,
                product.price,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✅ Added to cart!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(Icons.add_shopping_cart),
            label: Text("Add to Cart"),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              backgroundColor:AppColors.primaryColor,
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

