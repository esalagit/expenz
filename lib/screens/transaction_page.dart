import 'package:expenz/constans/colors.dart';
import 'package:expenz/constans/constans.dart';
import 'package:expenz/models/expenz_model.dart';
import 'package:expenz/widgets/expenz_card.dart';

import 'package:flutter/material.dart';

class TransactionPage extends StatefulWidget {
  final List<Expenz> expensesList;
  final void Function(Expenz) onDismissedExpenz;
  const TransactionPage({
    super.key,
    required this.expensesList,
    required this.onDismissedExpenz,
  });

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(kDefalutPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "See Your Financial Report",
                style: TextStyle(
                  color: kMainColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Expenses",
                style: TextStyle(
                  color: kBlack,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),

              SizedBox(
                height: MediaQuery.of(context).size.height * 0.35,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        physics: NeverScrollableScrollPhysics(),

                        itemCount: widget.expensesList.length,
                        itemBuilder: (context, index) {
                          Expenz expense = widget.expensesList[index];
                          return Dismissible(
                            key: ValueKey(expense),
                            direction: DismissDirection.startToEnd,
                            onDismissed: (direction) {
                              setState(() {
                                widget.onDismissedExpenz(expense);
                              });
                            },
                            child: ExpenzCard(
                              title: expense.title,
                              date: expense.date,
                              amount: expense.amount,
                              category: expense.category,
                              description: expense.description,
                              time: expense.time,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
