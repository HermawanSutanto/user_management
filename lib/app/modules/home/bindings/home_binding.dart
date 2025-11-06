import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/modules/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());

    Get.lazyPut<UserProvider>(() => UserProvider());
  }
}
