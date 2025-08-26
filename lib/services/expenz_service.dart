import 'dart:convert';

import 'package:expenz/models/expenz_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ExpenzService {
  //expenz save wena list eka
  // List<Expenz> expensesList = [];

  //shared pref wala data save karanne key value lesa nisa ehi key eka hada ganeema
  static const String _expenzKey = 'expenzes';

  //save the expenz in shared preferance
  Future<void> saveExpenzes(Expenz expense, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? existingExpenzes = prefs.getStringList(_expenzKey);

      //convet exsisting expenzes to expenz object

      List<Expenz> expenzObjectsList = [];

      if (existingExpenzes != null) {
        expenzObjectsList =
            existingExpenzes
                .map((e) => Expenz.fromJSON(json.decode(e)))
                .toList();
      }

      //add the new expense to expenzobjectList
      expenzObjectsList.add(expense);

      //convert list of expenz object back to list of Strings

      List<String> updatedExpenzes =
          expenzObjectsList.map((e) => json.encode(e.toJSON())).toList();

      await prefs.setStringList(_expenzKey, updatedExpenzes);

      //show message
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Expenz Added Succesfully!"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error on Adding Expenz!"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }
  //The process of save expenz with ID in shared preferace

  //load the expenz from shared preferancese

  Future<List<Expenz>> loadExpenzes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? existingExpenzes = prefs.getStringList(_expenzKey);

    //convert the existing expenses to a list of expenz object list

    List<Expenz> loadedExpenses = [];
    if (existingExpenzes != null) {
      loadedExpenses =
          existingExpenzes.map((e) => Expenz.fromJSON(json.decode(e))).toList();
    }
    return loadedExpenses;
  }

  //delete expense from shared preferrance using id

  Future<void> deleteExpenz(int id, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? existingExpenses = prefs.getStringList(_expenzKey);

      //convert to expense String List to expenz object List

      // create empty expenz object type list

      List<Expenz> exsistingExpenzObject = [];

      if (existingExpenses != null) {
        exsistingExpenzObject =
            existingExpenses
                .map((e) => Expenz.fromJSON(json.decode(e)))
                .toList();

        //remove the expenz using id into removeWhere method

        exsistingExpenzObject.removeWhere((expense) => expense.id == id);

        //convert exsistingExpenxObject List to String Type List and it inisialize to updated expenses list

        List<String> updatedexpensesList =
            exsistingExpenzObject.map((e) => json.encode(e.toJSON())).toList();

        //save in shared preferance

        await prefs.setStringList(_expenzKey, updatedexpensesList);

        //show snackbar

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Expenz delete successfully"),
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    } catch (error) {
      print(error.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error Deleting Expenz"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }
}
