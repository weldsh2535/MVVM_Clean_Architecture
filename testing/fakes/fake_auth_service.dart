import 'package:mvvm/data/services/auth_service.dart';
import 'package:mvvm/data/model/login_request_model.dart';
import 'package:mvvm/data/model/login_response_model.dart';

class FakeAuthService extends AuthService {
  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    if (request.email == 'test@example.com' && request.password == 'password123') {
      return LoginResponseModel(
        success: true,
        message: 'Login successful',
        token: 'fake_token_123',
        user: {
          'id': '1',
          'email': 'test@example.com',
          'name': 'Test User',
        },
      );
    }
    return LoginResponseModel(
      success: false,
      message: 'Invalid credentials',
    );
  }
}