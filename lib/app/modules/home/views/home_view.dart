import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_management/app/modules/home/controllers/home_controller.dart';
import 'package:user_management/app/routes/app_pages.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Tambahkan key ke Scaffold
      key: controller.scaffoldKey,

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => controller.openDrawer(),
        ),
        title: Obx(() {
          if (controller.isSearching.value) {
            return TextField(
              controller: controller.searchC,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Cari nama atau email...',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
              ),
              style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
              onChanged: (value) => controller.onSearchChanged(value),
            );
          } else {
            return const Text('Daftar User');
          }
        }),
        // 3. Hapus tombol logout dari actions (pindah ke drawer)
        actions: [
          Obx(() {
            if (controller.isSearching.value) {
              // Tampilkan tombol Clear saat sedang mencari
              return IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () => controller.clearSearch(),
              );
            } else {
              // Tampilkan tombol Search saat normal
              return IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => controller.startSearch(),
              );
            }
          }),
          IconButton(
            onPressed: () => controller.fetchUsers(
              page: 1,
              searchQuery: controller.searchQuery.value,
            ),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      // 4. Tambahkan properti 'drawer'
      drawer: Drawer(
        child: Obx(() {
          // Ambil data user yang sedang login
          final user = controller.currentUser.value;

          return ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                accountName: Text(user?.name ?? 'Nama Pengguna'),
                accountEmail: Text(user?.email ?? 'email@pengguna.com'),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  backgroundImage:
                      (user?.avatarUrl != null && user!.avatarUrl!.isNotEmpty)
                      ? NetworkImage(user.avatarUrl!)
                      : null,
                  child: (user?.avatarUrl == null || user!.avatarUrl!.isEmpty)
                      ? const Icon(Icons.person, size: 50, color: Colors.grey)
                      : null,
                ),
                decoration: const BoxDecoration(color: Colors.blue),
              ),
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Edit Profile'),
                onTap: () => controller.goToEditProfile(),
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () => controller.logout(),
              ),
            ],
          );
        }),
      ),

      // Isi body tetap sama, tidak perlu diubah
      body: Obx(() {
        if (controller.isLoading.value && controller.userList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        // 3. Tampilkan pesan jika hasil search kosong
        if (controller.userList.isEmpty) {
          return const Center(child: Text('User tidak ditemukan'));
        }

        return ListView.builder(
          itemCount: controller.userList.length,
          itemBuilder: (context, index) {
            final user = controller.userList[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage:
                    (user.avatarUrl != null && user.avatarUrl!.isNotEmpty)
                    ? NetworkImage(user.avatarUrl!)
                    : null,
                child: (user.avatarUrl == null || user.avatarUrl!.isEmpty)
                    ? const Icon(Icons.person)
                    : null,
              ),
              title: Text(user.name),
              subtitle: Text(user.email),
              onTap: () {
                Get.toNamed(Routes.DETAIL_USER + '/${user.id}');
              },
            );
          },
        );
      }),
    );
  }
}
