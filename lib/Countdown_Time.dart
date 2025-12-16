import 'dart:async';
import 'package:flutter/material.dart';

class MyCountdownTime extends StatefulWidget {
  const MyCountdownTime({super.key});

  @override
  State<MyCountdownTime> createState() => _MyCountdownTimeState();
}

class _MyCountdownTimeState extends State<MyCountdownTime> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _seconds = 0;
  String _message = "";

  /// Chuyển giây sang định dạng mm:ss
  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    String mm = minutes.toString().padLeft(2, '0');
    String ss = remainingSeconds.toString().padLeft(2, '0');
    return "$mm:$ss";
  }

  void _startCountdown() {
    if (_controller.text.isEmpty) return;
    int? inputSeconds = int.tryParse(_controller.text);
    if (inputSeconds == null || inputSeconds <= 0) return;

    setState(() {
      _seconds = inputSeconds;
      _message = "";
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          _message = "⏰ Hết giờ!";
        });
      }
    });
  }

  void _resetCountdown() {
    _timer?.cancel();
    setState(() {
      _seconds = 0;
      _message = "";
    });
    _controller.clear();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bộ đếm thời gian"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Nhập số giây cần đếm:"),
              const SizedBox(height: 10),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 30),
              Text(
                _formatTime(_seconds),
                style: TextStyle(
                  fontSize: 60,
                  color: _seconds > 0 ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _message,
                style: const TextStyle(fontSize: 25, color: Colors.redAccent),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _startCountdown,
                    child: const Text("Start"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _resetCountdown,
                    child: const Text("Reset"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
