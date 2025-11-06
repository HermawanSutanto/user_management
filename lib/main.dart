import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/routes/app_pages.dart';

void main() async {
  // Pastikan binding Flutter diinisialisasi
  WidgetsFlutterBinding.ensureInitialized();
  Get.lazyPut<UserProvider>(() => UserProvider());

  // Inisialisasi GetStorage
  await GetStorage.init();

  runApp(
    GetMaterialApp(
      title: "User Management",
      // Tentukan halaman awal Anda
      // Nanti kita bisa tambahkan logika splash screen di sini
      initialRoute: AppPages.INITIAL,

      // Daftarkan semua halaman/routes Anda
      getPages: AppPages.routes,

      // Daftarkan binding global Anda
      debugShowCheckedModeBanner: false,
    ),
  );
}
