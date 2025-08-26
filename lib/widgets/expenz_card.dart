import 'package:expenz/constans/colors.dart';
import 'package:expenz/models/expenz_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpenzCard extends StatelessWidget {
  final String title;
  final DateTime date;
  final double amount;
  final ExpenzCategory category;
  final String description;
  final DateTime time;
  const ExpenzCard({
    super.key,
    required this.title,
    required this.date,
    required this.amount,
    required this.category,
    required this.description,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: kGrey.withAlpha(50),
            spreadRadius: 7,
            blurRadius: 30,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,

            decoration: BoxDecoration(
              color: expenzCategoryColor[category]?.withAlpha(50),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                expenzCategoryImage[category]!,
                width: 20,
                height: 20,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: kBlack,
                ),
              ),

              Text(
                description,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: kGrey,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "-\$${amount.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: kRed,
                ),
              ),

              Text(
                DateFormat.jm().format(date),

                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: kGrey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
