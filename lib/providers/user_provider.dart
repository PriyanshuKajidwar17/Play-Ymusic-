import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {

  UserModel user = UserModel(
    username: "Guest",
    email: "guest@email.com",
    phone: "",
    profileImage: "",
    subscription: "Free",
  );

  void updateUser(UserModel newUser) {

    user = newUser;

    notifyListeners();
  }
}