import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart'; // <-- 1. Import GetStorage
// Import model Anda
import 'dart:developer'; // <-- 1. Import 'developer' untuk log yang lebih baik

class UserProvider extends GetConnect {
  final GetStorage box = GetStorage(); // <-- 2. Buat instance GetStorage
  @override
  void onInit() {
    // Ganti baseUrl sesuai platform Anda (Android/iOS)
    httpClient.baseUrl = 'http://hermawanstnto.biz.id/api';
    httpClient.timeout = const Duration(seconds: 30);

    // 3. (PENTING) Hapus komentar dan lengkapi bagian ini
    httpClient.addRequestModifier<dynamic>((request) {
      // Ambil token dari GetStorage
      String? token = box.read('token');

      // Jika token ada, tambahkan ke header
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // Selalu tambahkan header ini agar API Laravel tahu kita mau JSON
      request.headers['Accept'] = 'application/json';
      return request;
    });
    httpClient.addResponseModifier((request, response) {
      // Gunakan log() agar tidak terpotong di konsol
      log(
        '[API LOG] ${response.statusCode}\n'
        'URL: ${request.method} ${request.url}\n'
        'Body: ${response.bodyString}', // Gunakan bodyString agar bisa lihat JSON
        name: 'GetConnect',
      );

      return response;
    });
  }

  // === METODE AUTENTIKASI ===

  // Fungsi untuk Login
  Future<Response> login(String email, String password) {
    final body = {'email': email, 'password': password};
    // Melakukan POST request ke 'httpsa://api.domain.com/api/login'
    return post('/login', body);
  }

  // Fungsi untuk Register
  Future<Response> register(String name, String email, String password) {
    final body = {
      'name': name,
      'email': email,
      'password': password,
      // 'password_confirmation': password, // jika pakai Laravel
    };
    return post('/register', body);
  }

  // === METODE PENGGUNA (USER) ===

  // Fungsi untuk mengambil List User (dengan pagination)
  Future<Response> getListUsers(int page, {String? searchQuery}) {
    // 1. Siapkan query parameter dasar
    final query = {'page': page.toString()};

    // 2. Tambahkan parameter 'search' jika ada
    if (searchQuery != null && searchQuery.isNotEmpty) {
      query['search'] = searchQuery;
    }

    // 3. Kirim request dengan query yang sudah dinamis
    return get('/users', query: query);
  }

  // Fungsi untuk mengambil Detail User
  Future<Response> getDetailUser(String userId) {
    // Menggunakan path parameter
    // Hasil: 'httpsa://api.domain.com/api/users/1'
    return get('/users/$userId');
  }

  // Fungsi untuk Edit Profile (dengan gambar)
  Future<Response> editProfile(
    String userId,
    String name,
    String email,
    String? avatarPath,
  ) {
    // Kita gunakan FormData untuk upload file
    final form = FormData({
      'name': name,
      'email': email,
      '_method': 'POST', // Beberapa API (seperti Laravel) butuh ini
    });

    // Tambahkan file gambar jika ada
    if (avatarPath != null && avatarPath.isNotEmpty) {
      form.files.add(
        MapEntry(
          'avatar', // 'avatar' harus sesuai dengan nama field di API Anda
          MultipartFile(avatarPath, filename: avatarPath.split('/').last),
        ),
      );
    }

    // Gunakan post() untuk FormData, bukan put()
    return post('/users/$userId', form);
  }

  Future<Response> forgotPassword(String email) {
    // Gunakan package http atau GetConnect Anda
    return post('/forgot-password', {'email': email});
  }

  Future<Response> resetPassword(
    String email,
    String token,
    String password,
    String passwordConfirmation,
  ) {
    return post('/reset-password', {
      'email': email,
      'token': token,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });
  }
}
