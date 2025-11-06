import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';

class ForgotPasswordController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();

  final formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();

  var isLoading = false.obs;

  @override
  void onClose() {
    emailC.dispose();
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

  void sendResetLink() async {
    if (formKey.currentState!.validate()) {
      isLoading(true);
      try {
        // PANGGIL FUNGSI PROVIDER YANG BARU KITA BUAT
        final response = await userProvider.forgotPassword(emailC.text);

        // Cek status code
        if (response.statusCode == 200) {
          Get.snackbar(
            'Berhasil',
            response.body['message'], // Pesan dari API Laravel
            snackPosition: SnackPosition.TOP,
          );
          Get.back(); // Kembali ke halaman Login
        } else {
          // Tangani jika email tidak terdaftar (meskipun API kita selalu 200)
          // atau jika ada error validasi 422
          final error = response.body['message'] ?? 'Gagal mengirim link';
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
