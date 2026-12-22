//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:smarthaul_api/src/auth/api_key_auth.dart';
import 'package:smarthaul_api/src/auth/basic_auth.dart';
import 'package:smarthaul_api/src/auth/bearer_auth.dart';
import 'package:smarthaul_api/src/auth/oauth.dart';
import 'package:smarthaul_api/src/api/auth_api.dart';
import 'package:smarthaul_api/src/api/dapur_api.dart';
import 'package:smarthaul_api/src/api/komando_api.dart';
import 'package:smarthaul_api/src/api/lalu_lintas_api.dart';
import 'package:smarthaul_api/src/api/laporan_api.dart';
import 'package:smarthaul_api/src/api/layanan_api.dart';
import 'package:smarthaul_api/src/api/logistik_api.dart';
import 'package:smarthaul_api/src/api/publik_api.dart';
import 'package:smarthaul_api/src/api/relawan_api.dart';
import 'package:smarthaul_api/src/api/struktur_api.dart';
import 'package:smarthaul_api/src/api/sync_api.dart';

class SmarthaulApi {
  static const String basePath = r'http://localhost:8000/api/v1';

  final Dio dio;
  SmarthaulApi({
    Dio? dio,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : 
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Get AuthApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthApi getAuthApi() {
    return AuthApi(dio);
  }

  /// Get DapurApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DapurApi getDapurApi() {
    return DapurApi(dio);
  }

  /// Get KomandoApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  KomandoApi getKomandoApi() {
    return KomandoApi(dio);
  }

  /// Get LaluLintasApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LaluLintasApi getLaluLintasApi() {
    return LaluLintasApi(dio);
  }

  /// Get LaporanApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LaporanApi getLaporanApi() {
    return LaporanApi(dio);
  }

  /// Get LayananApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LayananApi getLayananApi() {
    return LayananApi(dio);
  }

  /// Get LogistikApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LogistikApi getLogistikApi() {
    return LogistikApi(dio);
  }

  /// Get PublikApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PublikApi getPublikApi() {
    return PublikApi(dio);
  }

  /// Get RelawanApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RelawanApi getRelawanApi() {
    return RelawanApi(dio);
  }

  /// Get StrukturApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  StrukturApi getStrukturApi() {
    return StrukturApi(dio);
  }

  /// Get SyncApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SyncApi getSyncApi() {
    return SyncApi(dio);
  }
}
