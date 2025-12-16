import 'package:flutter/material.dart';
import 'package:flutter_nhom_4/token.dart';
import 'package:flutter_nhom_4/user_Profile.dart';

class FormLogin extends StatefulWidget {
  const FormLogin({super.key});

  @override
  State<FormLogin> createState() => _FormLoginState();
}

class _FormLoginState extends State<FormLogin> {
  final _formKey = GlobalKey<FormState>();
  final test_api = API();
  String _username = '';
  String _password = '';
  bool _obscurePassword = true;
  bool _isLoading = false;

  // --- HÀM XỬ LÝ MỚI GỌN GÀNG HƠN ---
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Gọi class Api đã tạo
    LoginResponse? result = await test_api.login(_username, _password);

    setState(() => _isLoading = false);

    if (result != null) {
      // Thành công -> Chuyển màn hình
      if (mounted) {
        Navigator.pushNamed(context, '/profileLogin', arguments: result);
      }
    } else {
      // Thất bại
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Đăng nhập thất bại! Kiểm tra lại User/Pass"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  // ------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login với Dio"),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return Center(
      child: Container(
        width: 650,
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Username Field
              TextFormField(
                initialValue: "emilys",
                decoration: const InputDecoration(
                  labelText: 'Tên người dùng',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (val) => val!.isEmpty ? "Nhập user" : null,
                onChanged: (val) => _username = val,
                onSaved: (val) => _username = val!,
              ),
              const SizedBox(height: 15),

              // Password Field
              TextFormField(
                initialValue: "emilyspass",
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                validator: (val) =>
                    val!.length < 6 ? "Mật khẩu > 6 ký tự" : null,
                onChanged: (val) => _password = val,
                onSaved: (val) => _password = val!,
              ),
              const SizedBox(height: 20),

              // Button
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () {
                          // Gán giá trị mặc định nếu user không gõ gì (để test nhanh)
                          if (_username.isEmpty) _username = "emilys";
                          if (_password.isEmpty) _password = "emilyspass";
                          _handleLogin();
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          "Đăng nhập",
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
