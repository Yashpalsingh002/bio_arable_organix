import 'dart:io';
import 'package:bio_arable_organix/providers/auth_provider.dart';
import 'package:bio_arable_organix/screens/WishlistScreen.dart';
import 'package:bio_arable_organix/screens/login_page.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../screens/profile_screen.dart';
import '../screens/orders_screen.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color:  AppColors.primaryColor),
            accountName: Text(user.name,style: TextStyle(color: Colors.black)),
            accountEmail: Text(user.email,style: TextStyle(color: Colors.black),),
            currentAccountPicture: CircleAvatar(
              backgroundImage: user.imagePath.isNotEmpty
                  ? FileImage(File(user.imagePath))
                  : AssetImage('assets/product_images/yash1.jpg',) as ImageProvider,
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profile'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => loginpage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.list_alt),
            title: Text('My Orders'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => OrdersScreen()),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.favorite),
            title: Text('Wishlist'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WishlistScreen()),
              );
            },
          ),
          Divider(),
    ListTile(
    leading: Icon(
    context.watch<AuthProvider>().isLoggedIn ? Icons.logout : Icons.login,
    ),
    title: Text(
    context.watch<AuthProvider>().isLoggedIn ? 'Logout' : 'Login',
    ),
    onTap: () {
    if (context.read<AuthProvider>().isLoggedIn) {
    // Logout process
    context.read<AuthProvider>().logout();
    Navigator.of(context).pop(); // close drawer
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Logout successful!')),
    );
    } else {
    // Navigate to Login Screen (if you have one)
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
      );
    }
    },
    ),



    ],
      ),
    );
  }
}
