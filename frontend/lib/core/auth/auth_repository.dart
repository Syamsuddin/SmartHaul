import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Token hanya di penyimpanan aman (docs/09 melarang SharedPreferences).
class AuthRepository {
  new({required this._api, required this._storage});

  static const namaEntriToken = 'token_smarthaul';
  static const kunciPengguna = 'pengguna_smarthaul';

  final AuthApi _api;
  final FlutterSecureStorage _storage;

  Future<Pengguna> masuk({
    required String login,
    required String password,
    required String perangkat,
    String? captcha,
  }) async {
    try {
      final respons = await _api.authLoginPost(
        loginRequest: LoginRequest(
          login: login,
          password: password,
          perangkat: perangkat,
          captcha: captcha,
        ),
      );
      final data = respons.data!;
      await _storage.write(key: namaEntriToken, value: data.token);
      await _simpanPengguna(data.pengguna);
      return data.pengguna;
    } on DioException catch (e) {
      throw GalatApi.dariDio(e);
    }
  }

  Future<Pengguna> me() async {
    try {
      final respons = await _api.meGet();
      final pengguna = respons.data!;
      await _simpanPengguna(pengguna);
      return pengguna;
    } on DioException catch (e) {
      throw GalatApi.dariDio(e);
    }
  }

  Future<String?> tokenTersimpan() => _storage.read(key: namaEntriToken);

  /// Salinan profil untuk pemulihan sesi saat offline (docs/14).
  Future<Pengguna?> penggunaTersimpan() async {
    final mentah = await _storage.read(key: kunciPengguna);
    if (mentah == null) return null;
    return Pengguna.fromJson(
      jsonDecode(mentah) as Map<String, dynamic>,
    );
  }

  Future<void> _simpanPengguna(Pengguna p) {
    return _storage.write(key: kunciPengguna, value: jsonEncode(p.toJson()));
  }

  Future<void> hapusToken() async {
    await _storage.delete(key: namaEntriToken);
    await _storage.delete(key: kunciPengguna);
  }

  Future<void> keluar() async {
    try {
      await _api.authLogoutPost();
    } on DioException catch (_) {
      // Logout tetap lanjut saat offline; token lokal tetap dihapus.
    }
    await hapusToken();
  }
}
