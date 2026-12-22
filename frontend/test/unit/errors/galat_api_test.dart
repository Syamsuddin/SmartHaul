import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/errors/error_text.dart';
import 'package:smarthaul/core/errors/galat_api.dart';

void main() {
  group('pembaca amplop Error', () {
    test('mengambil code, message, details', () {
      final g = GalatApi.dariAmplop({
        'error': {
          'code': 'terlalu_sering',
          'message': 'Tunggu 30 detik.',
          'details': {'coba_lagi_detik': 30},
        },
      }, statusCode: 429);
      expect(g.code, 'terlalu_sering');
      expect(g.message, 'Tunggu 30 detik.');
      expect(g.cobaLagiDetik, 30);
      expect(g.statusCode, 429);
      expect(g.terlaluSering, isTrue);
    });

    test('amplop rusak → internal dengan pesan generik', () {
      final g = GalatApi.dariAmplop('bukan json', statusCode: 500);
      expect(g.code, 'internal');
      expect(g.message, ErrorText.generik);
    });
  });

  group('pembaca IsiError langsung (item sync)', () {
    test('code internal dikenali', () {
      final g = GalatApi.dariIsi({
        'code': 'internal',
        'message': 'Gangguan server.',
      });
      expect(g.internal, isTrue);
      expect(g.message, 'Gangguan server.');
    });

    test('message kosong → teks baku per kode', () {
      final g = GalatApi.dariIsi({'code': 'tidak_sah', 'message': ''});
      expect(g.message, ErrorText.sesiBerakhir);
      expect(g.tidakSah, isTrue);
    });
  });

  group('dariDio', () {
    final requestOptions = RequestOptions(path: '/x');

    test('timeout & koneksi → jaringan', () {
      for (final tipe in [
        DioExceptionType.connectionTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.connectionError,
      ]) {
        final g = GalatApi.dariDio(
          DioException(requestOptions: requestOptions, type: tipe),
        );
        expect(g.jaringan, isTrue, reason: '$tipe');
        expect(g.message, ErrorText.jaringan);
      }
    });

    test('badResponse memakai amplop', () {
      final g = GalatApi.dariDio(
        DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: requestOptions,
            statusCode: 401,
            data: {
              'error': {'code': 'tidak_sah', 'message': 'Token kedaluwarsa.'},
            },
          ),
        ),
      );
      expect(g.tidakSah, isTrue);
      expect(g.message, 'Token kedaluwarsa.');
    });
  });

  test('teks tidak pernah dari toString exception', () {
    const g = GalatApi(code: 'validasi', message: 'Periksa isian.');
    expect(ErrorText.untuk('validasi', g.message), 'Periksa isian.');
    expect(ErrorText.untuk('kode_asing'), ErrorText.generik);
  });
}
