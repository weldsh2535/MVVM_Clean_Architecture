import '../model/login_request_model.dart';
import '../model/login_response_model.dart';
import '../services/auth_service.dart';
import '../../domain/models/user_model.dart';

class AuthRepository {
  final AuthService _authService = AuthService();

  Future<UserModel?> login(String email, String password) async {
    final request = LoginRequestModel(email: email, password: password);
    final response = await _authService.login(request);
    
    if (response.success && response.user != null) {
      return UserModel.fromJson({
        ...response.user!,
        'token': response.token,
      });
    }
    return null;
  }
}