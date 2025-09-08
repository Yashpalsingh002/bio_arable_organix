// import 'package:flutter/material.dart';
// import '../models/user.dart';
//
// class UserProvider with ChangeNotifier {
//   UserModel _user = UserModel(
//     name: 'Yashpal Singh',
//     email: 'yashpal@example.com',
//     phone: '9876543210',
//     imagePath: '',
//   );
//
//   UserModel get user => _user;
//
//   void updateUser(String name, String email, String phone,) {
//     _user = UserModel(name: name, email: email, phone: phone, imagePath: _user.imagePath,);
//     notifyListeners();
//   }
//   void updateImage(String newPath) {
//     _user = UserModel(
//       name: _user.name,
//       email: _user.email,
//       phone: _user.phone,
//       imagePath: newPath,
//     );
//     notifyListeners();
//   }
// }
import '../models/user.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  UserModel _user = UserModel(
    name: 'Yashpal Singh',
    email: 'yashpal@example.com',
    phone: '9876543210',
    imagePath: '', // Default empty
  );

  UserModel get user => _user;

  void updateUser(String name, String email, String phone) {
    _user = UserModel(
      name: name,
      email: email,
      phone: phone,
      imagePath: _user.imagePath, // Keep old image
    );
    notifyListeners();
  }

  void updateImage(String newPath) {
    _user = UserModel(
      name: _user.name,
      email: _user.email,
      phone: _user.phone,
      imagePath: newPath,
    );
    notifyListeners();
  }
}


