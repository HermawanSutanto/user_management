// app/modules/reset_password/controllers/reset_password_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/routes/app_pages.dart'; // Impor rute Anda

class ResetPasswordController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();

  // MENANGKAP PARAMETER DARI DEEP LINK
  final String? token = Get.parameters['token'];
  final String? email = Get.parameters['email'];

  final formKey = GlobalKey<FormState>();
  final passwordC = TextEditingController();
  final confirmPasswordC = TextEditingController();

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Jika link dibuka tanpa token, tendang kembali ke login
    if (token == null || email == null) {
      Get.snackbar(
        'Error',
        'Link reset password tidak valid atau kedaluwarsa.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      Get.offAllNamed(Routes.LOGIN); // Arahkan ke halaman login Anda
    }
  }

  @override
  void onClose() {
    passwordC.dispose();
    confirmPasswordC.dispose();
    super.onClose();
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password tidak boleh kosong';
    }
    if (value != passwordC.text) {
      return 'Password tidak cocok';
    }
    return null;
  }

  void submitResetPassword() async {
    if (formKey.currentState!.validate()) {
      isLoading(true);
      try {
        // Panggil fungsi BARU di provider Anda
        final response = await userProvider.resetPassword(
          email!,
          token!,
          passwordC.text,
          confirmPasswordC.text,
        );

        if (response.statusCode == 200) {
          Get.snackbar(
            'Berhasil',
            response.body['message'], // Pesan dari API
            snackPosition: SnackPosition.TOP,
          );
          Get.offAllNamed(Routes.LOGIN); // Kirim ke login setelah sukses
        } else {
          final error = response.body['message'] ?? 'Gagal mereset password';
          Get.snackbar('Gagal', error, snackPosition: SnackPosition.TOP);
        }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Tidak dapat terhubung ke server',
          snackPosition: SnackPosition.TOP,
        );
      } finally {
        isLoading(false);
      }
    }
  }
}
