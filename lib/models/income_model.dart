import 'package:flutter/material.dart';

enum IncomeCategory { freelance, salary, passive, sale }

final Map<IncomeCategory, String> incomeCatgoryImages = {
  IncomeCategory.freelance: "assets/images/freelance.png",
  IncomeCategory.salary: "assets/images/car.png",
  IncomeCategory.passive: "assets/images/health.png",
  IncomeCategory.sale: "assets/images/salary.png",
};

final Map<IncomeCategory, Color> incomeCategoryColor = {
  IncomeCategory.freelance: Color(0xffE57373),
  IncomeCategory.passive: Color(0xffE79322),
  IncomeCategory.salary: Color(0xffE21234),
  IncomeCategory.sale: Color(0xffE00000),
};

class Income {
  final int id;
  final String title;
  final double amount;
  final IncomeCategory category;
  final DateTime date;
  final DateTime time;
  final String description;

  Income({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.time,
    required this.description,
  });
}
