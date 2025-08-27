import 'dart:convert';

import 'package:expenz/models/income_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IncomeService {
  //shared pref wala data save karanne key value lesa nisa ehi key eka hada ganeema
  static const String _incomeKey = 'incomes';

  //save the income in shared preferance

  Future<void> saveIncome(Income income, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? exsistingIncomes = prefs.getStringList(_incomeKey);

      //convet exsisting incomes to income object

      List<Income> incomeObjectList = [];

      if (exsistingIncomes != null) {
        incomeObjectList =
            exsistingIncomes
                .map((e) => Income.fromJSON(json.decode(e)))
                .toList();
      }

      //add the new income to list

      incomeObjectList.add(income);

      //convert list of income object back to list of Strings

      List<String> updatedIncomes =
          incomeObjectList.map((e) => json.encode(e.toJSON())).toList();

      //save the updatedIncome List  in shared preferance

      await prefs.setStringList(_incomeKey, updatedIncomes);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Income Added Succesfully!"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error on Adding Income!"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  //load the incomes from shared preferancese

  Future<List<Income>> loadIncomes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? exsistingIncomes = prefs.getStringList(_incomeKey);

    //convert the existingincomesList to a list of incomeobject list

    List<Income> loadedIncomes = [];

    if (exsistingIncomes != null) {
      loadedIncomes =
          exsistingIncomes.map((e) => Income.fromJSON(json.decode(e))).toList();
    }
    return loadedIncomes;
  }

  //delete income from shared preferrance using id

  Future<void> deleteIncome(int id, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? exsistingIncomes = prefs.getStringList(_incomeKey);

      //convert to income String List to income object List

      // create empty income object type list

      List<Income> exsistingIncomeObject = [];

      if (exsistingIncomes != null) {
        exsistingIncomeObject =
            exsistingIncomes
                .map((e) => Income.fromJSON(json.decode(e)))
                .toList();

        //remove the income using id into removeWhere method

        exsistingIncomeObject.removeWhere((income) => income.id == id);

        //convert exsistingincomeObject List to String Type List and it inisialize to updated income list

        List<String> updatedincomeList =
            exsistingIncomeObject.map((e) => json.encode(e.toJSON())).toList();

        //save in shared preferance

        await prefs.setStringList(_incomeKey, updatedincomeList);

        //show snackbar

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Income delete successfully"),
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
            content: Text("Error Deleting Income"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }
}
