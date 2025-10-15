import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ui_design_task/screen/controller/lpg_controller.dart';
import 'package:ui_design_task/screen/screen/lpg_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => LpgController())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LpgScreen());
  }
}
