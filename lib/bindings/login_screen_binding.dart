import 'package:get/get.dart';
import 'package:task_10_local_json/controller/auth_controller.dart';

class LoginScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
