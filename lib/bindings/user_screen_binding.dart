import 'package:get/get.dart';
import 'package:task_10_local_json/controller/user_screen_controller.dart';

class UserScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserScreenController>(() => UserScreenController());
  }
}
