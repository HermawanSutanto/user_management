import 'package:get/get.dart';
import 'package:user_management/app/data/providers/user_provider.dart';
import 'package:user_management/app/modules/forgot_password/controllers/forgot_password_controller.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
    Get.lazyPut<UserProvider>(() => UserProvider());
  }
}
