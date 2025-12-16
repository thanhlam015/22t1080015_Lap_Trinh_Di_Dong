import 'package:flutter/material.dart';

class BmiResult {
  final String category;
  final Color color;
  final String description;
  BmiResult({
    required this.category,
    required this.color,
    required this.description,
  });
}

class BMI extends StatefulWidget {
  const BMI({super.key});

  @override
  State<BMI> createState() => _BMIState();
}

class _BMIState extends State<BMI> {
  double _height = 0.0;
  double _weight = 0.0;
  double _bmi = 0.0;
  final _formKey = GlobalKey<FormState>();

  BmiResult _getBmiResult() {
    if (_bmi == 0.0) {
      return BmiResult(
        category: 'Chờ nhập liệu',
        color: Colors.blueGrey,
        description: '',
      );
    }

    if (_bmi < 18.5) {
      return BmiResult(
        category: 'Thiếu cân',
        color: Colors.blue.shade700,
        description: '',
      );
    } else if (_bmi < 24.9) {
      return BmiResult(
        category: 'Bình Thường',
        color: Colors.green.shade700,
        description: '',
      );
    } else if (_bmi < 29.9) {
      return BmiResult(
        category: 'Thừa cân',
        color: Colors.orange.shade700,
        description: '',
      );
    } else {
      return BmiResult(
        category: 'Béo phì',
        color: Colors.red.shade700,
        description: '',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Tính chỉ số BMI',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 19, 135, 71),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Center(child: myBody()),
        ),
      ),
    );
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [block1()],
    );
  }

  Widget block1() {
    final result = _getBmiResult();

    return Column(
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  labelText: 'Chiều cao (m)',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (value) {
                  setState(() {
                    _height = double.tryParse(value) ?? 0.0;
                  });
                },
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      double.tryParse(value) == null) {
                    return 'Vui lòng nhập chiều cao hợp lệ';
                  }
                  if (double.parse(value) <= 0) {
                    return 'Chiều cao phải lớn hơn 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  labelText: 'Cân nặng (kg)',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (value) => setState(() {
                  _weight = double.tryParse(value) ?? 0.0;
                }),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      double.tryParse(value) == null) {
                    return 'Vui lòng nhập cân nặng hợp lệ';
                  }
                  if (double.parse(value) <= 0) {
                    return 'Cân nặng phải lớn hơn 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 19, 135, 71),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      _bmi = _height > 0 ? _weight / (_height * _height) : 0.0;
                    });
                  }
                },
                icon: const Icon(Icons.calculate, size: 20),
                label: const Text(
                  'Tính BMI',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 50),

        if (_bmi > 0)
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Chỉ số BMI: ${_bmi.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: result.color,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                'Phân loại: ${result.category}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: result.color,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
