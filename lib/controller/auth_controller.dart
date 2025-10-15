import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:task_10_local_json/data/local_auth_user_repository.dart';
import 'package:task_10_local_json/data/remote_auth_user_repository.dart';
import 'package:task_10_local_json/domain/auth_user.dart';
import 'package:task_10_local_json/route/route_names.dart';

class AuthController extends GetxController {
  final RemoteAuthUserRepository remoteAuthRepository;
  final LocalAuthUserRepository localAuthRepository;

  final status = RxStatus.loading().obs;
  final Rxn<AuthUser> authUser = Rxn<AuthUser>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  AuthController()
    : localAuthRepository = LocalAuthUserRepository(),
      remoteAuthRepository = RemoteAuthUserRepository();

  @override
  void onInit() {
    super.onInit();
    init();
  }

  Future<void> init() async {
    status.value = RxStatus.loading();
    final user = await localAuthRepository.loadUserSession();
    if (user != null) {
      authUser.value = user;
      Get.offNamed(RouteNames.user);
    } else {
      authUser.value = null;
    }
    status.value = RxStatus.success();
  }

  void login(String username, String password) async {
    status.value = RxStatus.loading();
    try {
      final user = await remoteAuthRepository.loginWithEmailAndPassword(
        username,
        password,
      );
      authUser.value = user;
      await localAuthRepository.saveUserSession(user);
      status.value = RxStatus.success();
      Get.offNamed(RouteNames.user);
    } catch (e) {
      status.value = RxStatus.error(e.toString());
    }
  }

  void logout() async {
    await localAuthRepository.clearUserSession();
    authUser.value = null;
    Get.offNamed(RouteNames.login);
    status.value = RxStatus.success();
  }
}
