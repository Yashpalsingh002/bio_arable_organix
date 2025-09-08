import 'package:bio_arable_organix/screens/checkout_screen.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          leading: BackButton(color: Colors.white),
        backgroundColor: AppColors.primaryColor,
          title: Text('Your Cart', style:TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900
          ),)),
      body: Column(
        children: [
          Card(
            margin: EdgeInsets.all(15),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: TextStyle(fontSize: 20)),
                  Spacer(),
                  Chip(
                    label: Text('₹${cart.totalAmount.toStringAsFixed(2)}'),
                    backgroundColor: Colors.green.shade100,
                  ),
                  TextButton(
                    child: Text('Order now'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CheckoutScreen()),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cart.itemCount,
              itemBuilder: (ctx, i) {
                final cartItem = cart.items.values.toList()[i];
                final productId = cart.items.keys.toList()[i];
                return ListTile(
                  title: Text(cartItem.title),
                  subtitle:
                  Text('₹${cartItem.price} x ${cartItem.quantity}'),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      cart.removeItem(productId);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

