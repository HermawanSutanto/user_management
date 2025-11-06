import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:user_management/app/data/models/user_model.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/modules/home/controllers/home_controller.dart';
import 'dart:developer'; // <-- 1. TAMBAHKAN IMPORT INI

class EditProfileController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();
  final HomeController homeController = Get.find<HomeController>();
  final GetStorage box = GetStorage();

  late User currentUser;
  final formKey = GlobalKey<FormState>();
  final nameC = TextEditingController();
  final emailC = TextEditingController();

  var isLoading = false.obs;

  // Variabel reaktif untuk menampilkan gambar di UI
  var displayImageUrl = Rxn<String>();

  // Variabel untuk menyimpan path FILE gambar baru (yang akan di-upload)
  var newAvatarFilePath = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    // Ambil data user yang sedang login dari HomeController
    currentUser = homeController.currentUser.value!;

    // Isi form dengan data saat ini
    nameC.text = currentUser.name;
    emailC.text = currentUser.email;
    displayImageUrl.value = currentUser.avatarUrl;
    // --- 2. TAMBAHKAN BLOK LOG INI ---
    log(
      '[EditProfile] Data dimuat:\n'
      'User ID: ${currentUser.id}\n'
      'Nama: ${nameC.text}\n'
      'Email: ${emailC.text}\n'
      'URL Avatar: ${displayImageUrl.value}',
      name: 'EditProfileController',
    );
  }

  // Langkah 1: Ambil Gambar
  void pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      cropImage(image.path);
    }
  }

  // Langkah 2: Crop Gambar
  void cropImage(String filePath) async {
    final ImageCropper cropper = ImageCropper();
    final CroppedFile? croppedFile = await cropper.cropImage(
      sourcePath: filePath,

      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Gambar',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: true,
        ),
        IOSUiSettings(
          title: 'Crop Gambar',
          aspectRatioLockEnabled: true,
          resetAspectRatioEnabled: false,
          aspectRatioPresets: [CropAspectRatioPreset.square],
          aspectRatioPickerButtonHidden: true,

          // Sembunyikan tombol untuk ganti rasio, karena kita hanya mau 'square'
        ),
      ],
    );

    if (croppedFile != null) {
      // Perbarui UI untuk menampilkan gambar lokal yang baru di-crop
      displayImageUrl.value = croppedFile.path;
      // Simpan path file baru untuk dikirim ke API
      newAvatarFilePath.value = croppedFile.path;
    }
  }

  // Langkah 3: Update Profile ke API
  void updateProfile() async {
    if (formKey.currentState!.validate()) {
      isLoading(true);
      try {
        final response = await userProvider.editProfile(
          currentUser.id,
          nameC.text,
          emailC.text,
          newAvatarFilePath.value, // Kirim path file BARU (bisa null)
        );

        if (response.statusCode == 200) {
          // Sukses
          final User updatedUser = User.fromJson(response.body['user']);

          // 1. Simpan user baru ke GetStorage
          await box.write('user', updatedUser.toJson());

          // 2. Update data di HomeController
          homeController.currentUser.value = updatedUser;

          Get.back(); // Kembali ke halaman Home
          Get.snackbar(
            'Berhasil',
            'Profile Anda berhasil diperbarui.',
            snackPosition: SnackPosition.TOP,
          );
        } else {
          // Gagal
          final error = response.body['message'] ?? 'Gagal memperbarui profile';
          Get.snackbar('Update Gagal', error, snackPosition: SnackPosition.TOP);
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

  @override
  void onClose() {
    nameC.dispose();
    emailC.dispose();
    super.onClose();
  }
}
