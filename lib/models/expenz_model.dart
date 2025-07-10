import 'package:flutter/material.dart';

enum ExpenzCategory { shopping, subcription, food, health, transport }

final Map<ExpenzCategory, String> expenzCategoryImage = {
  ExpenzCategory.food: "assets/images/restaurant.png",
  ExpenzCategory.health: "assets/images/health.png",
  ExpenzCategory.shopping: "assets/images/bag.png",
  ExpenzCategory.subcription: "assets/images/bill.png",
  ExpenzCategory.transport: "assets/images/car.png",
};

final Map<ExpenzCategory, Color> expenzCategoryColor = {
  ExpenzCategory.food: Color(0xff151515),
  ExpenzCategory.health: Color(0xff993930),
  ExpenzCategory.shopping: Color(0xff897654),
  ExpenzCategory.subcription: Color(0xff009911),
  ExpenzCategory.transport: Color(0xff443256),
};

class Expenz {
  final int id;
  final String title;
  final double amount;
  final ExpenzCategory category;
  final DateTime date;
  final DateTime time;
  final String description;

  Expenz({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.time,
    required this.description,
  });

  Map<String, dynamic> toJSON() {
    return {
      "id": id,
      "title": title,
      "amount": amount,
      "category": category.index,
      "date": date.toIso8601String(),
      "time": time.toIso8601String(),
      "description": description,
    };
  }

  factory Expenz.fromJSON(Map<String, dynamic> json) {
    return Expenz(
      id: json["id"],
      title: json["title"],
      amount: json["amount"],
      category: ExpenzCategory.values[json["category"]],
      date: DateTime.parse(json["date"]),
      time: DateTime.parse(json["time"]),
      description: json["description"],
    );
  }
}
