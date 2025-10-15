import 'package:get/get.dart';
import 'package:task_10_local_json/data/local_user_repository.dart';
import 'package:task_10_local_json/data/remote_user_repository.dart';
import 'package:task_10_local_json/data/user_repository.dart';
import 'package:task_10_local_json/domain/user.dart';

class UserScreenController extends GetxController {
  static const loadFromLocal = true;
  final status = RxStatus.loading().obs;
  final users = <User>[].obs;

  final UserRepository userRepository;

  UserScreenController()
    : userRepository = loadFromLocal
          ? LocalUserRepository()
          : RemoteUserRepository();

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  void fetchUsers() async {
    try {
      status.value = RxStatus.loading();
      final fetchedUsers = await userRepository.fetchUsers();
      users.assignAll(fetchedUsers);
      status.value = RxStatus.success();
    } catch (e) {
      status.value = RxStatus.error(e.toString());
    }
  }
}
