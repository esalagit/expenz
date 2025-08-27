import 'package:expenz/constans/colors.dart';
import 'package:expenz/models/expenz_model.dart';
import 'package:expenz/models/income_model.dart';
import 'package:expenz/screens/add_new_page.dart';
import 'package:expenz/screens/budget_page.dart';
import 'package:expenz/screens/home_page.dart';
import 'package:expenz/screens/profile_page.dart';
import 'package:expenz/screens/transaction_page.dart';
import 'package:expenz/services/expenz_service.dart';
import 'package:expenz/services/income_service.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  List<Expenz> expenzList = [];
  List<Income> incomeList = [];

  //function to fetch expenses
  void fetchAllExpenses() async {
    List<Expenz> loadedExpenses = await ExpenzService().loadExpenzes();
    setState(() {
      expenzList = loadedExpenses;
    });
  }

  //function to fetch incomes

  void fetchAllIncomes() async {
    List<Income> loadedIncomes = await IncomeService().loadIncomes();
    setState(() {
      incomeList = loadedIncomes;
    });
  }

  //fuction to add a new expense

  void addNewExpense(Expenz newExpenz) {
    ExpenzService().saveExpenzes(newExpenz, context);

    //update the list of expenz

    setState(() {
      expenzList.add(newExpenz);
    });
  }

  //fuction to add a new income

  void addNewIncome(Income newIncome) {
    IncomeService().saveIncome(newIncome, context);

    //update the list of income

    setState(() {
      incomeList.add(newIncome);
    });
  }

  @override
  void initState() {
    super.initState();

    setState(() {
      fetchAllExpenses();
      fetchAllIncomes();
    });
  }

  //function to remove a expenz

  void removeExpenz(Expenz expenses) {
    ExpenzService().deleteExpenz(expenses.id, context);

    setState(() {
      expenzList.remove(expenses);
    });
  }

  //function to remove a income

  void removeIncome(Income income) {
    IncomeService().deleteIncome(income.id, context);

    setState(() {
      incomeList.remove(income);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(),
      TransactionPage(
        expensesList: expenzList,
        onDismissedExpenz: removeExpenz,
        incomeList: incomeList,
        onDismissedIncome: removeIncome,
      ),

      AddNewPage(addExpenz: addNewExpense, addIncome: addNewIncome),
      BudgetPage(),
      ProfilePage(),
    ];
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: kWhite,
        selectedItemColor: kMainColor,
        unselectedItemColor: kGrey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_rounded),
            label: "transactions",
          ),
          BottomNavigationBarItem(
            icon: Container(
              decoration: BoxDecoration(
                color: kMainColor,
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(10),
              child: Icon(Icons.add, color: kWhite, size: 30),
            ),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.rocket), label: "Budget"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: pages[_currentIndex],
    );
  }
}
