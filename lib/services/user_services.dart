import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserServices {
  static Future<void> storeUserDetails({
    required String username,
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
      await prefs.setString("username", username);
      await prefs.setString("email", email);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("User name and Email Stroed Succecfully")),
        );
      }
    } catch (err) {
      err.toString();
    }
  }

  //method to check username is saved in shared preferance
  static Future<bool> checkUsernameisHave() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString('username');
    return username != null;
  }

  //method to get the user name and email to show home screen
  static Future<Map<String, String>> getUserNameandEmail() async {
    SharedPreferences userData = await SharedPreferences.getInstance();
    String? username = userData.getString('username');
    String? email = userData.getString('email');
    return {"username": username!, "email": email!};
  }
}
