import 'package:flutter/material.dart';
import 'package:ui_design_task/helpers/appcolors.dart';
import 'package:ui_design_task/helpers/screen_config.dart';
import 'package:ui_design_task/helpers/size_exentsion.dart';
import 'package:ui_design_task/helpers/sizedbox.dart';
import 'package:ui_design_task/screen/widgets/lpgoverview_card.dart';
import 'package:ui_design_task/screen/widgets/order_card.dart';

class LpgScreen extends StatefulWidget {
  const LpgScreen({super.key});

  @override
  State<LpgScreen> createState() => _LpgScreenState();
}

class _LpgScreenState extends State<LpgScreen> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: Appcolors.white,
      appBar: AppBar(
        backgroundColor: Appcolors.white,
        surfaceTintColor: Appcolors.white,
        leading: Padding(
          padding: const EdgeInsets.all(15),
          child: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/Group 34.png"),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        title: Text(
          "LPG",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Appcolors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          Image.asset(
            "assets/images/Notification.png",
            height: 30,
            width: 30,
            fit: BoxFit.contain,
          ),
          sizedBoxWithWidth(10),
          Image.asset(
            "assets/images/ProfileImage.png",
            height: 30,
            width: 30,
            fit: BoxFit.contain,
          ),
          sizedBoxWithWidth(20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 50,
                    width: 400,
                    decoration: BoxDecoration(
                      color: Appcolors.white,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Appcolors.grey),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/Frame.png",
                          height: 20,
                          width: 20,
                          fit: BoxFit.contain,
                        ),
                        sizedBoxWithWidth(10),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search Orders",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 50,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Appcolors.blue,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Image.asset(
                      "assets/images/Calendar.png",
                      height: 20,
                      width: 20,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
              sizedBoxWithHeight(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "LPG Overview",
                    style: TextStyle(
                      color: Appcolors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      child: Row(
                        children: [
                          Text(
                            "View All",
                            style: TextStyle(
                              color: Appcolors.blue,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          sizedBoxWithWidth(5),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Appcolors.blue,
                            size: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxWithHeight(20),
              Row(
                children: [
                  Expanded(
                    child: LpgoverviewCard(
                      image: "assets/images/Group 47406.png",
                      cardcolor: Appcolors.lightorange,
                      subject: "Total Amount",
                      rate: "30,000",
                    ),
                  ),
                  sizedBoxWithWidth(20),
                  Expanded(
                    child: LpgoverviewCard(
                      image: "assets/images/Group 47407.png",
                      cardcolor: Appcolors.lightblue,
                      subject: "Total Cylinders",
                      rate: "120",
                    ),
                  ),
                ],
              ),
              sizedBoxWithHeight(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recent Orders",
                    style: TextStyle(
                      color: Appcolors.black,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      child: Row(
                        children: [
                          Text(
                            "View All",
                            style: TextStyle(
                              color: Appcolors.blue,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          sizedBoxWithWidth(5),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Appcolors.blue,
                            size: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxWithHeight(20),
              Column(children: List.generate(2, (index) => OrderCard())),
            ],
          ),
        ),
      ),
    );
  }
}
 /// not completed due to time issue