import 'dart:convert';

import 'package:task_10_local_json/domain/auth_user.dart';
import 'package:task_10_local_json/service/api_exception.dart';
import 'package:task_10_local_json/service/api_service.dart';

class RemoteAuthUserRepository {
  final String authority = 'dummyjson.com';
  final String loginEndpoint = '/auth/login';
  final ApiService _apiService;

  // singleton pattern
  RemoteAuthUserRepository._([ApiService? apiService])
    : _apiService = apiService ?? ApiService.instance;
  static final RemoteAuthUserRepository instance = RemoteAuthUserRepository._();
  factory RemoteAuthUserRepository({ApiService? apiService}) {
    if (apiService != null) {
      return RemoteAuthUserRepository._(apiService);
    }
    return instance;
  }

  Future<AuthUser> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final response = await _apiService.post(
      loginEndpoint,
      authority: authority,
      body: json.encode({'username': email, 'password': password}),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final authUser = AuthUser.fromJson(response.body);
      return authUser;
    } else if (response.statusCode == 400) {
      throw ApiException(
        message: 'Invalid username or password',
        statusCode: response.statusCode,
      );
    } else {
      throw ApiException(
        message: 'Failed to login user. Status code: ${response.statusCode}',
        statusCode: response.statusCode,
      );
    }
  }
}
