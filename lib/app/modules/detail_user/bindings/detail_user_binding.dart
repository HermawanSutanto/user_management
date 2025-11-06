import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/modules/detail_user/controllers/detail_user_controller.dart';

class DetailUserBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailUserController>(() => DetailUserController());
    Get.lazyPut<UserProvider>(() => UserProvider());
  }
}
