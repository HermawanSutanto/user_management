import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:user_management/app/data/models/user_model.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();
  final GetStorage box = GetStorage();

  final formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passwordC = TextEditingController();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  @override
  void onClose() {
    emailC.dispose();
    passwordC.dispose();
    super.onClose();
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    return null;
  }

  void login() async {
    if (formKey.currentState!.validate()) {
      isLoading(true);
      try {
        final response = await userProvider.login(emailC.text, passwordC.text);

        if (response.statusCode == 200) {
          // Sukses
          final data = response.body;
          final token = data['token'];
          final user = User.fromJson(data['user']);

          // Simpan token dan data user
          await box.write('token', token);
          await box.write('user', user.toJson());

          Get.snackbar(
            'Login Berhasil',
            'Selamat datang kembali, ${user.name}',
            snackPosition: SnackPosition.TOP,
          );

          // Pindah ke Halaman Home
          Get.offAllNamed(Routes.HOME);
        } else {
          // Gagal
          final error = response.body['message'] ?? 'Login gagal';
          Get.snackbar('Login Gagal', error, snackPosition: SnackPosition.TOP);
        }
      } catch (e, s) {
        // <-- 1. Tambahkan ', s' (untuk stack trace)
        Get.snackbar(
          'Error',
          'Terjadi kesalahan: $e', // <-- 2. Tampilkan error 'e' yang sebenarnya
          snackPosition: SnackPosition.TOP,
        );
        print('ERROR: $e'); // <-- 3. Cetak ke konsol
        print('STACKTRACE: $s'); // <-- 4. Cetak stack trace
      } finally {
        isLoading(false);
      }
    }
  }
}
