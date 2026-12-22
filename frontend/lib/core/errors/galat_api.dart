import 'package:dio/dio.dart';
import 'package:smarthaul/core/errors/error_text.dart';

/// Satu model galat untuk dua pembaca: amplop `Error` (respons biasa)
/// dan `IsiError` langsung (item sync `ditolak`) — docs/27.
class GalatApi implements Exception {
  const new({
    required this.code,
    required this.message,
    this.details,
    this.statusCode,
  });

  /// Pembaca amplop `{error: {code, message, details}}`.
  factory dariAmplop(Object? data, {int? statusCode}) {
    if (data is Map && data['error'] is Map) {
      return .dariIsi(
        (data['error'] as Map).cast<String, dynamic>(),
        statusCode: statusCode,
      );
    }
    return GalatApi(
      code: 'internal',
      message: ErrorText.generik,
      statusCode: statusCode,
    );
  }

  /// Pembaca `IsiError` langsung: {code, message, details?}.
  factory dariIsi(Map<String, dynamic> isi, {int? statusCode}) {
    final code = isi['code'] as String? ?? 'internal';
    final message = isi['message'] as String?;
    final details = isi['details'];
    return GalatApi(
      code: code,
      message: ErrorText.untuk(code, message),
      details: details is Map ? details.cast<String, Object>() : null,
      statusCode: statusCode,
    );
  }

  factory dariDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.transformTimeout:
        return const GalatApi(code: 'jaringan', message: ErrorText.jaringan);
      case DioExceptionType.badResponse:
        return .dariAmplop(
          e.response?.data,
          statusCode: e.response?.statusCode,
        );
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (e.error is GalatApi) return e.error! as GalatApi;
        return const GalatApi(code: 'jaringan', message: ErrorText.jaringan);
    }
  }

  final String code;
  final String message;
  final Map<String, Object>? details;
  final int? statusCode;

  bool get jaringan => code == 'jaringan';
  bool get tidakSah => code == 'tidak_sah';
  bool get internal => code == 'internal';
  bool get terlaluSering => code == 'terlalu_sering';

  int? get cobaLagiDetik {
    final nilai = details?['coba_lagi_detik'];
    return nilai is int ? nilai : int.tryParse('$nilai');
  }

  @override
  String toString() => 'GalatApi($code): $message';
}
