import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for AuthApi
void main() {
  final instance = SmarthaulApi().getAuthApi();

  group(AuthApi, () {
    // Masuk, terbitkan token Sanctum
    //
    //Future<LoginResponse> authLoginPost(LoginRequest loginRequest) async
    test('test authLoginPost', () async {
      // TODO
    });

    // Cabut token aktif
    //
    //Future authLogoutPost() async
    test('test authLogoutPost', () async {
      // TODO
    });

    // Profil, peran, modul, lingkup zona koordinasi
    //
    //Future<Pengguna> meGet() async
    test('test meGet', () async {
      // TODO
    });

  });
}
