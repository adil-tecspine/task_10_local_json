import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:task_10_local_json/data/user_repository.dart';
import 'package:task_10_local_json/domain/user.dart';

class LocalUserRepository implements UserRepository {
  final String _fileDir = 'assets';
  final String _fileName = 'users.json';

  @override
  Future<List<User>> fetchUsers() async {
    try {
      final jsonString = await rootBundle.loadString('$_fileDir/$_fileName');
      final List<dynamic> jsonData = json.decode(jsonString);
      return jsonData
          .map((jsonValue) => User.fromMap(jsonValue as Map<String, dynamic>))
          .toList();
    } catch (e) {
      log('Error fetching users: $e');
      rethrow;
    }
  }
}
