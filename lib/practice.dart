import 'package:flutter/material.dart';

class MyPractice extends StatelessWidget {
  const MyPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giao diện lớp học')),
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return ListView(
      scrollDirection: Axis.vertical,
      children: List.generate(20, (index) => block()),
    );
  }

  Widget block() {
    var title = "XML và ứng dụng - Nhóm 1";
    var subtitle = "2025-2026.1.TIN4583.001";
    var quality = "58 học viên";
    return Container(
      height: 300,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: NetworkImage(
            'https://images2.thanhnien.vn/528068263637045248/2025/2/28/4bfbc183ab35156b4c24-1740731128297228563789.jpeg', // ← thay bằng link ảnh thật
          ),
          fit: BoxFit.cover, // ảnh phủ kín container
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 20)),
                  Text(subtitle, style: TextStyle(fontSize: 15)),
                ],
              ),
              Text(quality, style: TextStyle(fontSize: 15)),
            ],
          ),

          IconButton(
            onPressed: () {
              print("Hello");
            },
            icon: Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }

  Widget block2() {
    var title = "Lập trình ứng dụng cho các thiết bị di động - Nhóm 6";
    var subtitle = "2025-2026.1.TIN4403.006";
    var quality = "58 học viên";
    return Container(
      height: 120,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        color: Colors.amberAccent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 20)),
                  Text(subtitle, style: TextStyle(fontSize: 15)),
                ],
              ),
              Text(quality, style: TextStyle(fontSize: 15)),
            ],
          ),
          IconButton(
            onPressed: () {
              print("Hello");
            },
            icon: Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }

  Widget block3() {
    var title = "Lập trình ứng dụng cho các thiết bị di động - Nhóm 5";
    var subtitle = "2025-2026.1.TIN4403.005";
    var quality = "58 học viên";
    return Container(
      height: 120,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        color: Colors.amberAccent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(title, style: TextStyle(fontSize: 20)),
                  Text(subtitle, style: TextStyle(fontSize: 15)),
                ],
              ),
              Text(quality, style: TextStyle(fontSize: 15)),
            ],
          ),
          IconButton(
            onPressed: () {
              print("Hello");
            },
            icon: Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var title = "Lập trình ứng dụng cho các thiết bị di động - Nhóm 4";
    var subtitle = "2025-2026.1.TIN4403.004";
    var quality = "55 học viên";
    return Container(
      height: 120,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        color: Colors.amberAccent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(title, style: TextStyle(fontSize: 20)),
                  Text(subtitle, style: TextStyle(fontSize: 15)),
                ],
              ),
              Text(quality, style: TextStyle(fontSize: 15)),
            ],
          ),
          IconButton(
            onPressed: () {
              print("Hello");
            },
            icon: Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }

  Widget block5() {
    var title = "Lập trình ứng dụng cho các thiết bị di động - Nhóm 3";
    var subtitle = "2025-2026.1.TIN4403.003";
    var quality = "58 học viên";
    return Container(
      height: 120,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        color: Colors.amberAccent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 20)),
                  Text(subtitle, style: TextStyle(fontSize: 15)),
                ],
              ),
              Text(quality, style: TextStyle(fontSize: 15)),
            ],
          ),
          IconButton(
            onPressed: () {
              print("Hello");
            },
            icon: Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }
}
