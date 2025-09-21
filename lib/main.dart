import 'package:bgclr_change_using_provider/controller/clr_screen_controller.dart';
import 'package:bgclr_change_using_provider/view/clr_screen/clr_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ClrScreenController()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: ClrScreen()),
    );
  }
}
