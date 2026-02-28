import 'package:flutter_test/flutter_test.dart';
import 'package:mvvm/ui/features/login/view_models/login_view_model.dart';

void main() {
  group('LoginViewModel Tests', () {
    test('Initial state is correct', () {
      final viewModel = LoginViewModel();
      
      expect(viewModel.isLoading, false);
      expect(viewModel.errorMessage, null);
      expect(viewModel.user, null);
    });
  });
}