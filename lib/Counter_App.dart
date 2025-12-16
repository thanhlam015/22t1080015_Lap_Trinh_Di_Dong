import 'dart:math';
import 'package:flutter/material.dart';

class MyCounterApp extends StatefulWidget {
  const MyCounterApp({super.key});

  @override
  State<MyCounterApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyCounterApp> {
  var numberCounter = 0;
  Color numberColor = Colors.red;
  List<Color> listColor = [
    Colors.black,
    Colors.red,
    Colors.blue,
    Colors.pink,
    Colors.purple,
  ];
  List<String> listColorString = ['red', 'blue', 'black', 'pink', 'purle'];
  void _increaseNumberCounter() {
    setState(() {
      numberCounter++;
      _changeColor();
    });
  }

  void _reduceNumberCounter() {
    setState(() {
      numberCounter--;
      _changeColor();
    });
  }

  void _changeColor() {
    var rand = Random();
    var numberRandom = rand.nextInt(5);
    setState(() {
      numberColor = listColor[numberRandom];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text("Giá trị hiện tại"),
          Text(
            "$numberCounter",
            style: TextStyle(fontSize: 50, color: numberColor),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  _reduceNumberCounter();
                },
                child: const Text("Giảm"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(onPressed: () {}, child: const Text("Đặt lại")),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  _increaseNumberCounter();
                },
                child: const Text("Tăng"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
