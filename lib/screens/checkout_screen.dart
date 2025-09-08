import 'package:bio_arable_organix/providers/orders_provider.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatefulWidget {
  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String address = '';
  String phone = '';

  void _placeOrder() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Future integration: Order save to Firebase

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('🎉 Order Placed Successfully!')),
      );

      Navigator.pop(context);
      Provider.of<OrdersProvider>(context, listen: false).addOrder(
        ['Product 1', 'Product 2'], // असली products को dynamic करो later
        999.0, // Cart से actual total amount भेजना है
      );

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout'),
        centerTitle: true,
        backgroundColor:AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Full Name'),
                validator: (value) =>
                value!.isEmpty ? 'Name is required' : null,
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Address'),
                validator: (value) =>
                value!.isEmpty ? 'Address is required' : null,
                onSaved: (value) => address = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                value!.isEmpty ? 'Phone is required' : null,
                onSaved: (value) => phone = value!,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor:   AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: Text('Place Order'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
