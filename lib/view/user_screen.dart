import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_10_local_json/controller/user_screen_controller.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserScreenController());
    return Scaffold(
      appBar: AppBar(title: Text('User List')),
      body: Obx(() {
        if (controller.status.value.isLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.status.value.isError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error! Try Again.', textAlign: TextAlign.center),
                ElevatedButton(
                  onPressed: () => controller.fetchUsers(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (controller.users.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('No data available.'),
                ElevatedButton(
                  onPressed: () => controller.fetchUsers(),
                  child: const Text('Fetch Data'),
                ),
              ],
            ),
          );
        } else {
          return RefreshIndicator(
            onRefresh: () async {
              controller.fetchUsers();
            },
            child: ListView.separated(
              separatorBuilder: (context, index) => const Divider(),
              itemCount: controller.users.length,
              itemBuilder: (context, index) {
                final user = controller.users[index];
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
