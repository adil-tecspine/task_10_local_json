import 'package:task_10_local_json/domain/user.dart';

abstract class UserRepository {
  Future<List<User>> fetchUsers();
}
