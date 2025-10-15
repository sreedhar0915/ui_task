import 'package:flutter/material.dart';
import 'package:ui_design_task/helpers/size_exentsion.dart';

Widget sizedBoxWithHeight(int? height) {
  return SizedBox(height: height!.h);
}

Widget sizedBoxWithWidth(int? width) {
  return SizedBox(width: width!.w);
}
