import 'package:get/get.dart';
import 'package:task_10_local_json/bindings/login_screen_binding.dart';
import 'package:task_10_local_json/bindings/user_screen_binding.dart';
import 'package:task_10_local_json/route/route_names.dart';
import 'package:task_10_local_json/view/login_screen.dart';
import 'package:task_10_local_json/view/user_screen.dart';

class AppRoute {
  AppRoute._();

  static const String initialRoute = RouteNames.login;

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: RouteNames.login,
      page: () => const LoginScreen(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: RouteNames.user,
      page: () => const UserScreen(),
      binding: UserScreenBinding(),
    ),
  ];
}
