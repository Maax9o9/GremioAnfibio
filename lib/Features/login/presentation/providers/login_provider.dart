import 'package:flutter/foundation.dart';

import '../../domain/entities/auth_entity.dart';
import '../../domain/usecases/login_usecase.dart';

class LoginProvider extends ChangeNotifier {
  final LoginUseCase useCase;

  LoginProvider({required this.useCase});

  bool isLoading = false;
  String? errorMessage;
  AuthEntity? user;

  String _formatError(Object error) {
    final message = error.toString();
    return message.replaceFirst('Exception: ', '');
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      user = await useCase(email: email, password: password);
    } catch (error) {
      errorMessage = _formatError(error);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
