import 'package:flutter/material.dart';

import 'package:flutter_nhom_4/main_home.dart';
import 'package:flutter_nhom_4/my_home_page.dart';
import 'package:flutter_nhom_4/my_place.dart';
import 'package:flutter_nhom_4/my_GuideToLayout.dart';
import 'package:flutter_nhom_4/practice.dart';
import 'package:flutter_nhom_4/Counter_App.dart';
import 'package:flutter_nhom_4/Color_Change_App.dart';
import 'package:flutter_nhom_4/Countdown_Time.dart';
import 'package:flutter_nhom_4/Form_BMI.dart';
import 'package:flutter_nhom_4/Form_Register.dart';
import 'package:flutter_nhom_4/Form_Report.dart';
import 'package:flutter_nhom_4/My_Product.dart';
import 'package:flutter_nhom_4/Product_Detail.dart';
import 'package:flutter_nhom_4/Form_Login.dart';
import 'package:flutter_nhom_4/From_Profile_Login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Danh sách Bài tập Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const MainHomeScreen(),

        '/bai1': (context) => const MyHomePage(),
        '/bai2': (context) => const MyPlace(),
        '/bai3': (context) => const MyGuidetolayout(),
        '/bai4': (context) => const MyPractice(),
        '/bai5': (context) => const MyCounterApp(),
        '/bai6': (context) => const MyChangeColor(),
        '/bai7': (context) => const MyCountdownTime(),
        '/bai8': (context) => const BMI(),

        '/login': (context) => const FormLogin(),
        '/bai10': (context) => const FormRegister(),
        '/bai11': (context) => const Report(),
        '/bai12': (context) => const MyProduct(),
        '/productDetail': (context) => const MyProductDetail(),
        '/profileLogin': (context) => const FromProfileLogin(),
      },
    );
  }
}
