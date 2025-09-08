 // import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import '../models/order.dart';
//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import '../models/order.dart';
// import '../providers/orders_provider.dart';
//
// class OrderDetailsScreen extends StatelessWidget {
//   final OrderItem order;
//
//   const OrderDetailsScreen({required this.order, Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Order Details'),
//         backgroundColor: Colors.green.shade700,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Order ID: ${order.id}', style: TextStyle(fontWeight: FontWeight.bold)),
//             SizedBox(height: 10),
//             Text('Amount: ₹${order.amount.toStringAsFixed(2)}'),
//             SizedBox(height: 10),
//             Text(
//               'Date: ${order.dateTime != null ? DateFormat('dd MMM yyyy – hh:mm a').format(order.dateTime!) : 'तिथि उपलब्ध नहीं'}',
//             ),
//             Divider(height: 30),
//             Text('Products:', style: TextStyle(fontWeight: FontWeight.bold)),
//             ...order.products.map((prod) => ListTile(
//               leading: Icon(Icons.check_circle_outline, color: Color(0xFF9ACD32)),
//               title: Text(prod),
//             )),
//             Spacer(),
//             if (!order.isCancelled)
//               ElevatedButton.icon(
//                 icon: Icon(Icons.cancel, color: Colors.white),
//                 label: Text('Cancel Order'),
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                 onPressed: () => _confirmCancel(context),
//               )
//             else
//               Text('Order has been cancelled.', style: TextStyle(color: Colors.red)),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _confirmCancel(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: Text('Confirm Cancellation'),
//         content: Text('Do you really want to cancel this order?'),
//         actions: [
//           TextButton(
//             child: Text('No, keep order'),
//             onPressed: () => Navigator.of(ctx).pop(),
//           ),
//           TextButton(
//             child: Text('Yes, cancel order'),
//             onPressed: () {
//               Provider.of<OrdersProvider>(context, listen: false)
//                   .cancelOrder(order.id);
//               Navigator.of(ctx).pop();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Order cancelled')),
//               );
//               Navigator.of(context).pop(); // वापस previous स्क्रीन पर जाएं
//             },
//           ),
//         ],
//       ),
//     );
//   }
//}
import 'package:bio_arable_organix/providers/wishlist_provider.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/order.dart';

class OrderDetailsScreen extends StatelessWidget {
    final OrderItem order;
OrderDetailsScreen({required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        centerTitle: true,
        title: Text('Order Details',
          style:TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900
          ),),
        backgroundColor:AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order ID: ${order.id}', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Amount: ₹${order.amount.toStringAsFixed(2)}'),
            SizedBox(height: 10),
            Text('Date: ${DateFormat('dd MMM yyyy – hh:mm a').format(order.dateTime)}'),
            Divider(height: 30),
            Text('Products:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...order.products.map((prod) => ListTile(
              leading: Icon(Icons.check_circle_outline, color:AppColors.primaryColor),
              title: Text(prod),
            )),
          ],
        ),
      ),
    );
  }
}


