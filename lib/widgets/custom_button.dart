import 'package:expenz/constans/colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String btnText;
  final Color btnColor;

  const CustomButton({
    super.key,
    required this.btnText,
    required this.btnColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.06,

      decoration: BoxDecoration(
        color: btnColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: Text(
          btnText,
          style: TextStyle(
            fontSize: 20,
            color: kWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
