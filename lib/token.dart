import 'package:dio/dio.dart';
import 'package:flutter_nhom_4/user_Profile.dart'; // Import file model chuẩn của bạn

class API {
  Future<LoginResponse?> login(String username, String password) async {
    try {
      var url = 'https://dummyjson.com/auth/login';
      var dio = Dio();

      var response = await dio.post(
        url,
        data: {'username': username, 'password': password},
        options: Options(contentType: Headers.jsonContentType),
      );

      if (response.statusCode == 200) {
        return LoginResponse.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        print('Lỗi API: ${e.response?.data['message'] ?? e.message}');
      } else {
        print('Lỗi khác: $e');
      }
    }
    return null;
  }
}

var test_api = API();
