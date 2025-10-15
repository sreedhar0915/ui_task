import 'package:flutter/material.dart';
import 'package:ui_design_task/helpers/appcolors.dart';
import 'package:ui_design_task/helpers/size_exentsion.dart';
import 'package:ui_design_task/helpers/sizedbox.dart';

class LpgoverviewCard extends StatelessWidget {
  final String image;
  final Color cardcolor;
  final String subject;
  final String rate;
  const LpgoverviewCard({
    super.key,
    required this.image,
    required this.cardcolor,
    required this.subject,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      decoration: BoxDecoration(
        color: cardcolor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(image, height: 80, width: 80, fit: BoxFit.contain),
          sizedBoxWithHeight(10),
          Text(
            subject,
            style: TextStyle(
              fontSize: 15.sp,
              color: Appcolors.black,
              fontWeight: FontWeight.normal,
            ),
          ),
          sizedBoxWithHeight(5),
          Text(
            rate,
            style: TextStyle(
              fontSize: 15.sp,
              color: Appcolors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
