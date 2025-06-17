import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserServices {
  static Future<void> storeUserDetails({
    required String userName,
    required String email,
    required String password,
    required String conformPassword,
    required BuildContext context,
  }) async {
    try {
      if (password != conformPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Password and Conform Password do not Match")),
        );
        return;
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("username", "userName");
      await prefs.setString("email", "email");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("User name and Email Stroed Succecfully")),
      );
    } catch (err) {
      err.toString();
    }
  }

  //method to check username is saved in shared preferance
  static Future<bool> checkUsernameisHave() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userName = prefs.getString('username');
    return userName != null;
  }
}
