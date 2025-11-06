import 'package:get/get.dart';
import 'package:user_management/app/data/models/user_model.dart';
import 'package:user_management/app/data/providers/user_provider.dart';

class DetailUserController extends GetxController {
  final UserProvider userProvider = Get.find<UserProvider>();

  // Variabel untuk menampung data user yang akan ditampilkan
  var user = Rxn<User>();
  var isLoading = true.obs;

  late String userId;

  @override
  void onInit() {
    super.onInit();
    // 1. Ambil 'id' dari parameter rute
    userId = Get.parameters['id']!;

    // 2. Panggil API
    fetchUserDetail();
  }

  void fetchUserDetail() async {
    try {
      isLoading(true);
      final response = await userProvider.getDetailUser(userId);

      if (response.statusCode == 200) {
        // 3. Simpan data user ke variabel reaktif
        user.value = User.fromJson(response.body);
      } else {
        Get.snackbar('Error', 'Gagal memuat detail user');
      }
    } catch (e) {
      Get.snackbar('Error', 'Tidak dapat terhubung ke server');
    } finally {
      isLoading(false);
    }
  }
}
