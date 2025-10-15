import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_10_local_json/controller/auth_controller.dart';
import 'package:task_10_local_json/controller/user_screen_controller.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserScreenController>();
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('User List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authController.logout();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (userController.status.value.isLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (userController.status.value.isError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error! Try Again.', textAlign: TextAlign.center),
                ElevatedButton(
                  onPressed: () => userController.fetchUsers(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (userController.users.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('No data available.'),
                ElevatedButton(
                  onPressed: () => userController.fetchUsers(),
                  child: const Text('Fetch Data'),
                ),
              ],
            ),
          );
        } else {
          return RefreshIndicator(
            onRefresh: () async {
              userController.fetchUsers();
            },
            child: ListView.separated(
              separatorBuilder: (context, index) => const Divider(),
              itemCount: userController.users.length,
              itemBuilder: (context, index) {
                final user = userController.users[index];
                return ListTile(
                  key: ValueKey(user.id),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                );
              },
            ),
          );
        }
      }),
    );
  }
}
