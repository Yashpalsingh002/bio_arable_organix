import 'package:bio_arable_organix/models/order.dart';
import 'package:bio_arable_organix/screens/order_details_screen.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:bio_arable_organix/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/orders_provider.dart';
//import 'package:intl/intl.dart';

class OrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ordersData = Provider.of<OrdersProvider>(context);

    return Scaffold(
      appBar: AppBar(
        // leading: Padding(
        //   padding: const EdgeInsets.all(8.0),
        //   child: CircleAvatar(
        //     radius: 20,
        //     backgroundImage: AssetImage('assets/logo/bioarable_logo.png',),
        //   ),
        // ),
        title: Text(
          ' Your order',

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
        ),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: ordersData.orders.length,
        itemBuilder: (ctx, i) {
          final order = ordersData.orders[i];
          return ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => OrderDetailsScreen(order: order),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.transparent),
              elevation: 0.0,
              shadowColor: Colors.transparent,
              backgroundColor: Colors.transparent,
            ),

            child: Card(
              margin: EdgeInsets.all(10),
              child: ListTile(
                title: Text('₹${order.amount.toStringAsFixed(2)}'),
                subtitle: order.dateTime != null
                    ? Text(
                        DateFormat(
                          'dd/MM/yyyy – hh:mm a',
                        ).format(order.dateTime!),
                      )
                    : Text(' Date not aviable'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          );
        },
      ),
    );
  }

  // DateFormat(String s) {}
}
