import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Report extends StatefulWidget {
  const Report({super.key});

  @override
  State<Report> createState() => _ReportState();
}

class _ReportState extends State<Report> {
  int? _rating;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          ' Gửi Phản Hồi',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 238, 82, 4),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(child: Center(child: myBody())),
            ),
          ],
        ),
      ),
    );
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [block1()],
    );
  }

  Widget block1() {
    return Column(
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    labelText: 'Họ và tên',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập họ và tên';
                    }
                    return null;
                  },
                ),
              ),
              // danhs gia sao
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<int>(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.star),
                    border: OutlineInputBorder(),
                    labelText: 'Đánh giá',
                  ),

                  initialValue: _rating,
                  items: List.generate(5, (index) {
                    int starCount = index + 1;
                    return DropdownMenuItem<int>(
                      value: starCount,
                      child: Text('$starCount sao'),
                    );
                  }),
                  onChanged: (value) {
                    setState(() {
                      _rating = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Vui lòng chọn đánh giá';
                    }
                    return null;
                  },
                ),
              ),
              // danh gia phan hoi
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Nội dung phản hồi',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập nội dung phản hồi';
                    }
                    return null;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 238, 82, 4),
                    textStyle: TextStyle(fontSize: 20),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Đang gửi phản hồi')),
                      );
                    }
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Gửi'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
