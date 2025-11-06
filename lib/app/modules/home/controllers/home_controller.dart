import 'package:flutter/material.dart'; // <-- Tambahkan import material
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:user_management/app/data/models/user_model.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/routes/app_pages.dart';

class HomeController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();
  final GetStorage box = GetStorage();

  // Kunci untuk mengontrol Scaffold (buka/tutup drawer)
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  var currentUser = Rxn<User>();
  var isLoading = true.obs;
  var userList = <User>[].obs;

  // --- Variabel Baru untuk Search ---
  final searchC = TextEditingController();
  var searchQuery = ''.obs; // Variabel reaktif untuk menampung query
  var isSearching = false.obs; // Untuk mengubah UI AppBar
  @override
  void onInit() {
    super.onInit();

    loadCurrentUser();
    debounce(
      searchQuery,
      (_) => fetchUsers(page: 1, searchQuery: searchQuery.value),
      time: const Duration(milliseconds: 500),
    );

    // 2. Panggil fetchUsers pertama kali (tanpa search)
    fetchUsers(page: 1);
  }

  // 3. Buat fungsi listener baru untuk text field
  void onSearchChanged(String query) {
    searchQuery.value = query;
  }

  void loadCurrentUser() {
    final userJson = box.read('user');
    if (userJson != null) {
      currentUser.value = User.fromJson(userJson);
    }
  }

  void fetchUsers({int page = 1, String? searchQuery}) async {
    // Tampilkan loading hanya jika ini adalah load awal (bukan search)
    if (page == 1 && (searchQuery == null || searchQuery.isEmpty)) {
      isLoading(true);
    }

    try {
      // 5. Teruskan searchQuery ke provider
      final response = await userProvider.getListUsers(
        page,
        searchQuery: searchQuery,
      );

      if (response.statusCode == 200) {
        final List<dynamic> listData = response.body['data'];
        final newList = listData.map((json) => User.fromJson(json)).toList();

        // Selalu ganti list dengan hasil baru (untuk search/refresh)
        userList.value = newList;
      } else {
        Get.snackbar('Error', 'Gagal memuat daftar user');
      }
    } catch (e) {
      Get.snackbar('Error', 'Tidak dapat terhubung ke server');
    } finally {
      isLoading(false);
    }
  }

  void startSearch() {
    isSearching(true);
  }

  void clearSearch() {
    searchC.clear();
    searchQuery.value = ''; // Ini akan otomatis memicu debounce
    isSearching(false);
  }

  // Fungsi untuk Logout (tetap sama)
  void logout() async {
    // Tutup drawer dulu jika sedang terbuka
    if (scaffoldKey.currentState?.isDrawerOpen ?? false) {
      scaffoldKey.currentState?.closeDrawer();
    }
    await box.remove('token');
    await box.remove('user');
    Get.offAllNamed(Routes.LOGIN);
  }

  // Fungsi baru untuk pindah ke halaman Edit Profile
  void goToEditProfile() {
    // Tutup drawer dulu
    scaffoldKey.currentState?.closeDrawer();

    // Arahkan ke rute Edit Profile
    // Get.toNamed(Routes.EDIT_PROFILE);

    // Untuk sementara, tampilkan snackbar karena halamannya belum ada
    Get.toNamed(Routes.EDIT_PROFILE);
  }

  // Fungsi baru untuk membuka drawer
  void openDrawer() {
    scaffoldKey.currentState?.openDrawer();
  }

  @override
  void onClose() {
    searchC.dispose();
    super.onClose();
  }
}
