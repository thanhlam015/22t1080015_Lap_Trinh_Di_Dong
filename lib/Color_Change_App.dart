import 'dart:math';

import 'package:flutter/material.dart';

class MyChangeColor extends StatefulWidget {
  const MyChangeColor({super.key});

  @override
  State<MyChangeColor> createState() => _MyChangeColorState();
}

class _MyChangeColorState extends State<MyChangeColor> {
  Color bgColor = Colors.purple;
  List<Color> listColor = [
    Colors.red,
    Colors.black,
    Colors.orange,
    Colors.pink,
    Colors.blue,
    Colors.purple,
  ];
  List<String> listColorString = [
    'red',
    'blue',
    'orange',
    'black',
    'pink',
    'purle',
  ];
  void _changeColor() {
    var rand = Random();
    var numberRandom = rand.nextInt(6);
    setState(() {
      bgColor = listColor[numberRandom];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change Color App"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Current Color"),
          Text("Purle"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  _changeColor();
                },
                child: Text("Change Color"),
              ),
              ElevatedButton(onPressed: () {}, child: Text("Reset")),
            ],
          ),
        ],
      ),
    );
  }
}
