import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../Core/constants/api_constants.dart';
import '../../models/sigin_model.dart';

abstract class RemoteSiginDataSource {
  Future<SiginModel> register({
    required String email,
    required String password,
  });
}

class RemoteSiginDataSourceImpl implements RemoteSiginDataSource {
  final http.Client client;

  RemoteSiginDataSourceImpl({required this.client});

  @override
  Future<SiginModel> register({
    required String email,
    required String password,
  }) async {
    final response = await client.post(
      ApiConstants.uri('/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return SiginModel.fromJson(json);
    }

    if (response.statusCode == 409) {
      throw Exception('Email ya registrado');
    }

    throw Exception('Error al registrar');
  }
}

