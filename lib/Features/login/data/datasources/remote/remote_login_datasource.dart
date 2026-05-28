import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../Core/constants/api_constants.dart';
import '../../models/login_model.dart';

abstract class RemoteLoginDataSource {
  Future<LoginModel> login({
    required String email,
    required String password,
  });
}

class RemoteLoginDataSourceImpl implements RemoteLoginDataSource {
  final http.Client client;

  RemoteLoginDataSourceImpl({required this.client});

  @override
  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    final response = await client.post(
      ApiConstants.uri('/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return LoginModel.fromJson(json);
    }

    if (response.statusCode == 401) {
      throw Exception('Credenciales invalidas');
    }

    throw Exception('Error al iniciar sesion');
  }
}

