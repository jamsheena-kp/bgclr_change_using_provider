import 'package:bgclr_change_using_provider/controller/clr_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClrScreen extends StatelessWidget {
  const ClrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.yellow,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "COLOUR SCREEN",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      backgroundColor: context.watch<ClrScreenController>().bgClr,
      body: Padding(
        padding: EdgeInsets.all(40),
        child: ListView.separated(
          itemBuilder:
              (context, index) => InkWell(
                onTap: () {
                  context.read<ClrScreenController>().clrChange(colors[index]);
                },
                child: Container(
                  height: 100,
                  width: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    color: colors[index],
                  ),
                ),
              ),
          separatorBuilder: (context, index) => SizedBox(height: 15),
          itemCount: colors.length,
        ),
      ),
    );
  }
}
