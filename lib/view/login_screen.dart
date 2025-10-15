import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_10_local_json/controller/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    return Obx(() {
      if (controller.status.value.isLoading) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      } else if (controller.status.value.isError) {
        return Scaffold(
          body: Center(
            child: Text('Error: ${controller.status.value.errorMessage}'),
          ),
        );
      } else {
        return Scaffold(
          appBar: AppBar(title: const Text('Login')),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Username'),
                  controller: controller.usernameController,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  controller: controller.passwordController,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Call login method from controller
                    controller.login('emilys', 'emilyspass');
                  },
                  child: const Text('Login'),
                ),
              ],
            ),
          ),
        );
      }
    });
  }
}
