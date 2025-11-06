import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_management/app/modules/detail_user/controllers/detail_user_controller.dart';

class DetailUserView extends GetView<DetailUserController> {
  const DetailUserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail User'), centerTitle: true),
      body: Obx(() {
        // Tampilkan loading
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Tampilkan jika user tidak ditemukan
        if (controller.user.value == null) {
          return const Center(child: Text('Gagal memuat data user.'));
        }

        // Tampilkan data jika sukses
        final user = controller.user.value!;

        // Format tanggal (opsional, tapi lebih rapi)
        final joinedDate = user.createdAt.toLocal().toString().split(' ')[0];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[200],
                  backgroundImage:
                      (user.avatarUrl != null && user.avatarUrl!.isNotEmpty)
                      ? NetworkImage(user.avatarUrl!)
                      : null,
                  child: (user.avatarUrl == null || user.avatarUrl!.isEmpty)
                      ? const Icon(Icons.person, size: 60, color: Colors.grey)
                      : null,
                ),
                const SizedBox(height: 24),
                Text(
                  user.name,
                  style: Get.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  user.email,
                  style: Get.textTheme.titleMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Tanggal Bergabung'),
                  subtitle: Text(joinedDate),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
