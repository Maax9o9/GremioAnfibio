import 'package:flutter/foundation.dart';

import '../../domain/entities/sigin_entity.dart';
import '../../domain/usecases/sigin_usecase.dart';

class SiginProvider extends ChangeNotifier {
  final SiginUseCase useCase;

  SiginProvider({required this.useCase});

  bool isLoading = false;
  String? errorMessage;
  SiginEntity? user;

  String _formatError(Object error) {
    final message = error.toString();
    return message.replaceFirst('Exception: ', '');
  }

  Future<void> register({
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
