import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/auth/auth_repository.dart';
import 'package:smarthaul/core/auth/perangkat.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

part 'klien_api.g.dart';

const _storage = FlutterSecureStorage();

/// Timeout 10 detik untuk operasi online-only (docs/08).
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: const String.fromEnvironment(
        'API_BASE',
        defaultValue: 'http://localhost:4010',
      ),
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {'X-Client': kIsWeb ? 'web' : 'aplikasi'},
    ),
  );
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storage.read(key: AuthRepository.namaEntriToken);
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        options.headers['X-Perangkat-Id'] = await Perangkat(_storage).id();
        handler.next(options);
      },
    ),
  );
  return dio;
}

@Riverpod(keepAlive: true)
AuthApi authApi(Ref ref) => AuthApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
SyncApi syncApi(Ref ref) => SyncApi(ref.watch(dioProvider));
