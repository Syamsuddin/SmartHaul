# smarthaul_api.api.LaporanApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**laporanGet**](LaporanApi.md#laporanget) | **GET** /laporan | Laporan kejadian (lingkup peran)
[**laporanIdPatch**](LaporanApi.md#laporanidpatch) | **PATCH** /laporan/{id} | Ubah status / prioritas / catatan
[**laporanIdTugaskanPost**](LaporanApi.md#laporanidtugaskanpost) | **POST** /laporan/{id}/tugaskan | Tugaskan relawan; status menjadi ditugaskan
[**laporanPost**](LaporanApi.md#laporanpost) | **POST** /laporan | Buat laporan (idempoten per client_uuid)
[**pesanWaGet**](LaporanApi.md#pesanwaget) | **GET** /pesan-wa | Kotak masuk + draf AI
[**pesanWaIdJadikanLaporanPost**](LaporanApi.md#pesanwaidjadikanlaporanpost) | **POST** /pesan-wa/{id}/jadikan-laporan | Petugas memverifikasi draf AI menjadi laporan (boleh mengoreksi isi draf)
[**webhookWaGet**](LaporanApi.md#webhookwaget) | **GET** /webhook/wa | Verifikasi webhook Meta (hub.challenge)
[**webhookWaPost**](LaporanApi.md#webhookwapost) | **POST** /webhook/wa | Terima pesan WA → antrean AI (tanda tangan X-Hub-Signature-256 wajib)


# **laporanGet**
> LaporanGet200Response laporanGet(haulId, jenis, status, page, perPage)

Laporan kejadian (lingkup peran)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final JenisLaporan jenis = ; // JenisLaporan | 
final StatusLaporan status = ; // StatusLaporan | 
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.laporanGet(haulId, jenis, status, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->laporanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **jenis** | [**JenisLaporan**](.md)|  | [optional] 
 **status** | [**StatusLaporan**](.md)|  | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**LaporanGet200Response**](LaporanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **laporanIdPatch**
> Laporan laporanIdPatch(id, laporanPatch)

Ubah status / prioritas / catatan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final LaporanPatch laporanPatch = ; // LaporanPatch | 

try {
    final response = api.laporanIdPatch(id, laporanPatch);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->laporanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **laporanPatch** | [**LaporanPatch**](LaporanPatch.md)|  | 

### Return type

[**Laporan**](Laporan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **laporanIdTugaskanPost**
> Laporan laporanIdTugaskanPost(id, laporanIdTugaskanPostRequest)

Tugaskan relawan; status menjadi ditugaskan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final LaporanIdTugaskanPostRequest laporanIdTugaskanPostRequest = ; // LaporanIdTugaskanPostRequest | 

try {
    final response = api.laporanIdTugaskanPost(id, laporanIdTugaskanPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->laporanIdTugaskanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **laporanIdTugaskanPostRequest** | [**LaporanIdTugaskanPostRequest**](LaporanIdTugaskanPostRequest.md)|  | 

### Return type

[**Laporan**](Laporan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **laporanPost**
> Laporan laporanPost(laporanInput)

Buat laporan (idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final LaporanInput laporanInput = ; // LaporanInput | 

try {
    final response = api.laporanPost(laporanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->laporanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **laporanInput** | [**LaporanInput**](LaporanInput.md)|  | 

### Return type

[**Laporan**](Laporan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pesanWaGet**
> PesanWaGet200Response pesanWaGet(status, page, perPage)

Kotak masuk + draf AI

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final StatusPesanWa status = ; // StatusPesanWa | 
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.pesanWaGet(status, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->pesanWaGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**StatusPesanWa**](.md)|  | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**PesanWaGet200Response**](PesanWaGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pesanWaIdJadikanLaporanPost**
> Laporan pesanWaIdJadikanLaporanPost(id, laporanInput)

Petugas memverifikasi draf AI menjadi laporan (boleh mengoreksi isi draf)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final LaporanInput laporanInput = ; // LaporanInput | 

try {
    final response = api.pesanWaIdJadikanLaporanPost(id, laporanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->pesanWaIdJadikanLaporanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **laporanInput** | [**LaporanInput**](LaporanInput.md)|  | 

### Return type

[**Laporan**](Laporan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookWaGet**
> String webhookWaGet(hubPeriodMode, hubPeriodVerifyToken, hubPeriodChallenge)

Verifikasi webhook Meta (hub.challenge)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final String hubPeriodMode = hubPeriodMode_example; // String | 
final String hubPeriodVerifyToken = hubPeriodVerifyToken_example; // String | 
final String hubPeriodChallenge = hubPeriodChallenge_example; // String | 

try {
    final response = api.webhookWaGet(hubPeriodMode, hubPeriodVerifyToken, hubPeriodChallenge);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->webhookWaGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **hubPeriodMode** | **String**|  | [optional] 
 **hubPeriodVerifyToken** | **String**|  | [optional] 
 **hubPeriodChallenge** | **String**|  | [optional] 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookWaPost**
> webhookWaPost(requestBody)

Terima pesan WA → antrean AI (tanda tangan X-Hub-Signature-256 wajib)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaporanApi();
final Map<String, Object> requestBody = Object; // Map<String, Object> | 

try {
    api.webhookWaPost(requestBody);
} catch on DioException (e) {
    print('Exception when calling LaporanApi->webhookWaPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **requestBody** | [**Map&lt;String, Object&gt;**](Object.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

