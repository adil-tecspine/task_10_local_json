import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_10_local_json/controller/user_screen_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
            child: ListView.builder(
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

// Consumer<UsersViewModel>(
//         builder: (context, userViewModel, child) {
//           if (userViewModel.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (userViewModel.hasError) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text('Error! Try Again.', textAlign: TextAlign.center),
//                   ElevatedButton(
//                     onPressed: () => userViewModel.fetchData(),
//                     child: const Text('Retry'),
//                   ),
//                 ],
//               ),
//             );
//           } else if (userViewModel.data.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text('No data available.'),
//                   ElevatedButton(
//                     onPressed: () => userViewModel.fetchData(),
//                     child: const Text('Fetch Data'),
//                   ),
//                 ],
//               ),
//             );
//           } else {
//             return RefreshIndicator(
//               onRefresh: () async {
//                 userViewModel.fetchData();
//               },
//               child: ListView.builder(
//                 itemCount: userViewModel.isSearching
//                     ? userViewModel.filterData.length
//                     : userViewModel.data.length,
//                 itemBuilder: (context, index) {
//                   final user = userViewModel.isSearching
//                       ? userViewModel.filterData[index]
//                       : userViewModel.data[index];
//                   return ListTile(
//                     key: ValueKey(user.id),
//                     title: Text(user.name),
//                     subtitle: Text(user.email),
//                     trailing: Text(user.phone),
//                   );
//                 },
//               ),
//             );
//           }
//         },
//       )
