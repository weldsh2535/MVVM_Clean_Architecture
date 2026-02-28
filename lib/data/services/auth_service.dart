import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/app_config.dart';
import '../model/login_request_model.dart';
import '../model/login_response_model.dart';

class AuthService {
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await http.post(
        Uri.parse('${AppConfig.apiBaseUrl}/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResponseModel.fromJson(jsonDecode(response.body));
      } else {
        return LoginResponseModel(
          success: false,
          message: 'Login failed: ${response.statusCode}',
        );
      }
    } catch (e) {
      return LoginResponseModel(
        success: false,
        message: 'Network error: $e',
      );
    }
  }
}