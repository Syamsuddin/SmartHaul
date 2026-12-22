# smarthaul_api.api.RelawanApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**checkinPost**](RelawanApi.md#checkinpost) | **POST** /checkin | Check-in dari QR kartu (idempoten per client_uuid)
[**penugasanGet**](RelawanApi.md#penugasanget) | **GET** /penugasan | Shift &amp; tugas (relawan hanya miliknya)
[**penugasanIdPatch**](RelawanApi.md#penugasanidpatch) | **PATCH** /penugasan/{id} | Ubah shift / status penugasan
[**penugasanPost**](RelawanApi.md#penugasanpost) | **POST** /penugasan | Tugaskan relawan aktif ke posko/subposko
[**relawanGet**](RelawanApi.md#relawanget) | **GET** /relawan | Daftar relawan (lingkup peran)
[**relawanIdDokumenJenisGet**](RelawanApi.md#relawaniddokumenjenisget) | **GET** /relawan/{id}/dokumen/{jenis} | Foto KTP / pas foto dari penyimpanan privat; setiap akses dicatat di log_audit
[**relawanIdKartuGet**](RelawanApi.md#relawanidkartuget) | **GET** /relawan/{id}/kartu | Kartu identitas PDF (admin, koord, relawan miliknya; hanya status aktif)
[**relawanIdPatch**](RelawanApi.md#relawanidpatch) | **PATCH** /relawan/{id} | Ubah data relawan
[**relawanIdVerifikasiPost**](RelawanApi.md#relawanidverifikasipost) | **POST** /relawan/{id}/verifikasi | calon → aktif atau ditolak (admin, koord zonanya)
[**relawanImporPost**](RelawanApi.md#relawanimporpost) | **POST** /relawan/impor | Impor massal CSV (admin, koord)
[**relawanPost**](RelawanApi.md#relawanpost) | **POST** /relawan | Daftarkan relawan (status calon)


# **checkinPost**
> Penugasan checkinPost(checkinPostRequest)

Check-in dari QR kartu (idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final CheckinPostRequest checkinPostRequest = ; // CheckinPostRequest | 

try {
    final response = api.checkinPost(checkinPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->checkinPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **checkinPostRequest** | [**CheckinPostRequest**](CheckinPostRequest.md)|  | 

### Return type

[**Penugasan**](Penugasan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penugasanGet**
> PenugasanGet200Response penugasanGet(haulId, relawanId, poskoId, page, perPage)

Shift & tugas (relawan hanya miliknya)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final String relawanId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String poskoId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.penugasanGet(haulId, relawanId, poskoId, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->penugasanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **relawanId** | **String**|  | [optional] 
 **poskoId** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**PenugasanGet200Response**](PenugasanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penugasanIdPatch**
> Penugasan penugasanIdPatch(id, penugasanInput)

Ubah shift / status penugasan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PenugasanInput penugasanInput = ; // PenugasanInput | 

try {
    final response = api.penugasanIdPatch(id, penugasanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->penugasanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **penugasanInput** | [**PenugasanInput**](PenugasanInput.md)|  | 

### Return type

[**Penugasan**](Penugasan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penugasanPost**
> Penugasan penugasanPost(penugasanInput)

Tugaskan relawan aktif ke posko/subposko

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final PenugasanInput penugasanInput = ; // PenugasanInput | 

try {
    final response = api.penugasanPost(penugasanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->penugasanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **penugasanInput** | [**PenugasanInput**](PenugasanInput.md)|  | 

### Return type

[**Penugasan**](Penugasan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanGet**
> RelawanGet200Response relawanGet(haulId, statusKeanggotaan, poskoId, q, page, perPage)

Daftar relawan (lingkup peran)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final StatusKeanggotaan statusKeanggotaan = ; // StatusKeanggotaan | 
final String poskoId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String q = q_example; // String | pencarian teks
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.relawanGet(haulId, statusKeanggotaan, poskoId, q, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **statusKeanggotaan** | [**StatusKeanggotaan**](.md)|  | [optional] 
 **poskoId** | **String**|  | [optional] 
 **q** | **String**| pencarian teks | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**RelawanGet200Response**](RelawanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanIdDokumenJenisGet**
> MultipartFile relawanIdDokumenJenisGet(id, jenis)

Foto KTP / pas foto dari penyimpanan privat; setiap akses dicatat di log_audit

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String jenis = jenis_example; // String | 

try {
    final response = api.relawanIdDokumenJenisGet(id, jenis);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanIdDokumenJenisGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **jenis** | **String**|  | 

### Return type

[**MultipartFile**](MultipartFile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/jpeg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanIdKartuGet**
> MultipartFile relawanIdKartuGet(id)

Kartu identitas PDF (admin, koord, relawan miliknya; hanya status aktif)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.relawanIdKartuGet(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanIdKartuGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**MultipartFile**](MultipartFile.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/pdf, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanIdPatch**
> Relawan relawanIdPatch(id, relawanInput)

Ubah data relawan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RelawanInput relawanInput = ; // RelawanInput | 

try {
    final response = api.relawanIdPatch(id, relawanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **relawanInput** | [**RelawanInput**](RelawanInput.md)|  | 

### Return type

[**Relawan**](Relawan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanIdVerifikasiPost**
> Relawan relawanIdVerifikasiPost(id, relawanIdVerifikasiPostRequest)

calon → aktif atau ditolak (admin, koord zonanya)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RelawanIdVerifikasiPostRequest relawanIdVerifikasiPostRequest = ; // RelawanIdVerifikasiPostRequest | 

try {
    final response = api.relawanIdVerifikasiPost(id, relawanIdVerifikasiPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanIdVerifikasiPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **relawanIdVerifikasiPostRequest** | [**RelawanIdVerifikasiPostRequest**](RelawanIdVerifikasiPostRequest.md)|  | 

### Return type

[**Relawan**](Relawan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanImporPost**
> RelawanImporPost202Response relawanImporPost(berkas, haulId)

Impor massal CSV (admin, koord)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final MultipartFile berkas = BINARY_DATA_HERE; // MultipartFile | 
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.relawanImporPost(berkas, haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanImporPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **berkas** | **MultipartFile**|  | 
 **haulId** | **String**|  | [optional] 

### Return type

[**RelawanImporPost202Response**](RelawanImporPost202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relawanPost**
> Relawan relawanPost(relawanInput)

Daftarkan relawan (status calon)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getRelawanApi();
final RelawanInput relawanInput = ; // RelawanInput | 

try {
    final response = api.relawanPost(relawanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RelawanApi->relawanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **relawanInput** | [**RelawanInput**](RelawanInput.md)|  | 

### Return type

[**Relawan**](Relawan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

