import 'dart:convert';

import 'package:task_10_local_json/data/user_repository.dart';
import 'package:task_10_local_json/domain/user.dart';
import 'package:task_10_local_json/service/api_exception.dart';
import 'package:task_10_local_json/service/api_service.dart';

class RemoteUserRepository implements UserRepository {
  final String endpoint = 'users';
  final ApiService apiService;

  // singleton pattern
  RemoteUserRepository._(this.apiService);
  static final RemoteUserRepository _instance = RemoteUserRepository._(
    ApiService(),
  );

  factory RemoteUserRepository() {
    return _instance;
  }

  @override
  Future<List<User>> fetchUsers() async {
    final response = await apiService.get(endpoint);

    try {
      final List<dynamic> data = json.decode(response.body) as List<dynamic>;
      return data
          .map((jsonValue) => User.fromMap(jsonValue as Map<String, dynamic>))
          .toList();
    } on FormatException catch (error) {
      throw ApiException(
        message: 'Unexpected response format while parsing users',
        cause: error,
        responseBody: response.body,
      );
    } on TypeError catch (error) {
      throw ApiException(
        message: 'Unexpected data structure while parsing users',
        cause: error,
        responseBody: response.body,
      );
    }
  }
}
