import 'package:flutter/material.dart';

class MyGuidetolayout extends StatelessWidget {
  const MyGuidetolayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GridView')),
      body: SafeArea(child: SingleChildScrollView(child: myBody())),
    );
  }

  Widget myBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        block1(),
        SizedBox(height: 20),
        block2(),
        SizedBox(height: 20),
        block3(),
        SizedBox(height: 50),
        block4(),
        SizedBox(height: 20),
        block5(),
        SizedBox(height: 20),
      ],
    );
  }

  Widget block1() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Icon(Icons.notifications, color: Colors.red),
        Icon(Icons.extension, color: Colors.red),
      ],
    );
  }

  Widget block2() {
    var Welcome = "Welcom,";
    var name = "Charlie";
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 50),
        children: <TextSpan>[
          TextSpan(
            text: Welcome,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const TextSpan(text: '\n'),
          TextSpan(text: name),
        ],
      ),
    );
  }

  Widget block3() {
    var searchHint = "search";
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.search, color: Colors.blue),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 48, 170, 207),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        hintText: searchHint,
      ),
    );
  }

  Widget block4() {
    var text = "Saved Places";
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        text: text,
      ),
    );
  }

  Widget block5() {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 2,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Image.asset("anh_1.jpg");
      },
    );
  }
}
