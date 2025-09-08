import 'package:bio_arable_organix/providers/user_provider.dart';
import 'package:bio_arable_organix/screens/edit_profile_screen.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:bio_arable_organix/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart'; // यह आपके Product model के लिए है
import '../providers/cart_provider.dart';
import 'login_page.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';


class loginpage extends StatelessWidget {
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;

    Future<void> _pickImage() async {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        userProvider.updateImage(pickedFile.path);
      }
    }
    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        // leading: Padding(
        //   padding: const EdgeInsets.all(8.0),
        //   child: CircleAvatar(
        //     radius: 20,
        //     backgroundImage: AssetImage('assets/logo/bioarable_logo.png',),
        //   ),
        // ),
        title: Text('Your Profile',

          style:TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900
          ),),
        backgroundColor:AppColors.primaryColor,
        actions: [
          IconButton(
            icon: Icon(Icons.login_outlined, color: Colors.white,),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );

              // Cart screen पर navigate
            },
          )
        ],
      ),
      // body: Padding(
      //   padding: const EdgeInsets.all(20.0),
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       CircleAvatar(
      //         radius: 50,
      //         backgroundImage: AssetImage(
      //             'assets/product_images/yash1.jpg'), // Add your image
      //       ),
      //       Text('Name: ${user.name}', style: TextStyle(fontSize: 18)),
      //       SizedBox(height: 10),
      //       Text('Email: ${user.email}', style: TextStyle(fontSize: 18)),
      //       SizedBox(height: 10),
      //       Text('Phone: ${user.phone}', style: TextStyle(fontSize: 18)),
      //       SizedBox(height: 30),
      //       Center(
      //         child: ElevatedButton.icon(
      //           onPressed: () {
      //             Navigator.push(
      //               context,
      //               MaterialPageRoute(builder: (_) => EditProfileScreen()),
      //             );
      //           },
      //           icon: Icon(Icons.edit),
      //           label: Text('Edit Profile'),
      //           style: ElevatedButton.styleFrom(
      //             backgroundColor: Color(0xFF9ACD32),
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: user.imagePath.isNotEmpty
                    ? FileImage(File(user.imagePath))
                    : AssetImage('assets/product_images/yash1.jpg') as ImageProvider,
                child: user.imagePath.isEmpty
                    ? Icon(Icons.camera_alt, size: 30, color: Colors.white)
                    : null,
              ),
            ),
            SizedBox(height: 20),
            Text('Name: ${user.name}', style: TextStyle(fontSize: 18)),
            Text('Email: ${user.email}', style: TextStyle(fontSize: 18)),
            Text('Phone: ${user.phone}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EditProfileScreen()),
                );
              },
              icon: Icon(Icons.edit),
              label: Text('Edit Profile'),
              style: ElevatedButton.styleFrom(backgroundColor:  AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
