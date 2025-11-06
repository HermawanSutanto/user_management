import 'package:get/get.dart';
import 'package:user_management/app/modules/Register/bindings/register_binding.dart';
import 'package:user_management/app/modules/detail_user/bindings/detail_user_binding.dart';
import 'package:user_management/app/modules/detail_user/views/detail_user_view.dart';
import 'package:user_management/app/modules/forgot_password/bindings/forgot_password_binding.dart';
import 'package:user_management/app/modules/forgot_password/views/forgot_password_view.dart';
import 'package:user_management/app/modules/home/bindings/home_binding.dart';
import 'package:user_management/app/modules/home/views/home_view.dart';
import 'package:user_management/app/modules/login/bindings/login_binding.dart';
import 'package:user_management/app/modules/login/views/login_view.dart';
import 'package:user_management/app/modules/register/views/register_view.dart';
import 'package:user_management/app/modules/edit_profile/bindings/edit_profile_binding.dart';
import 'package:user_management/app/modules/edit_profile/views/edit_profile_view.dart';
import 'package:user_management/app/modules/reset_password/bindings/reset_password_binding.dart';
import 'package:user_management/app/modules/reset_password/views/reset_password_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  // Tentukan rute awal di sini
  static const INITIAL = Routes.LOGIN;
  // (Nanti bisa diganti ke splash screen untuk cek token)

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_USER + '/:id', // <-- Terima parameter ID
      page: () => const DetailUserView(),
      binding: DetailUserBinding(),
    ),
  ];
}
