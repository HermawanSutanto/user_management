// app/modules/reset_password/bindings/reset_password_binding.dart

import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/modules/reset_password/controllers/reset_password_controller.dart';

class ResetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResetPasswordController>(() => ResetPasswordController());
    Get.lazyPut<UserProvider>(() => UserProvider());
  }
}
