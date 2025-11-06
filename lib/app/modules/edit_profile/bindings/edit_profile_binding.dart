import 'package:get/get.dart';
import 'package:user_management/app/modules/edit_profile/controllers/edit_profile_controller.dart';
import 'package:user_management/app/data/providers/user_provider.dart';

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditProfileController>(() => EditProfileController());
    Get.lazyPut<UserProvider>(() => UserProvider());
  }
}
