part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const LOGIN = _Paths.LOGIN;
  static const REGISTER = _Paths.REGISTER;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;

  static const EDIT_PROFILE = _Paths.EDIT_PROFILE; // <-- TAMBAHKAN INI
  static const DETAIL_USER = _Paths.DETAIL_USER; // <-- TAMBAHKAN INI
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const RESET_PASSWORD = '/reset-password';
  static const EDIT_PROFILE = '/edit-profile'; // <-- TAMBAHKAN INI
  static const DETAIL_USER = '/detail-user'; // <-- TAMBAHKAN INI
}
