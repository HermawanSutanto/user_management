import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';

class RegisterController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();

  final formKey = GlobalKey<FormState>();
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  final confirmPasswordC = TextEditingController();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  @override
  void onClose() {
    nameC.dispose();
    emailC.dispose();
    passwordC.dispose();
    confirmPasswordC.dispose();
    super.onClose();
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    return null;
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
    if (value.length < 6) {
      return 'Password minimal 6 karakter';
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

  void register() async {
    if (formKey.currentState!.validate()) {
      isLoading(true);
      try {
        final response = await userProvider.register(
          nameC.text,
          emailC.text,
          passwordC.text,
        );

        if (response.statusCode == 201 || response.statusCode == 200) {
          Get.snackbar(
            'Registrasi Berhasil',
            'Akun Anda telah dibuat. Silakan login.',
            snackPosition: SnackPosition.TOP,
          );
          Get.back(); // Kembali ke halaman Login
        } else {
          final error = response.body['message'] ?? 'Registrasi gagal';
          Get.snackbar(
            'Registrasi Gagal',
            error,
            snackPosition: SnackPosition.TOP,
          );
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
