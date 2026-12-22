# smarthaul_api.api.KomandoApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**aiRingkasanGet**](KomandoApi.md#airingkasanget) | **GET** /ai/ringkasan | Ringkasan AI tersimpan (terbaru dulu)
[**aiRingkasanPost**](KomandoApi.md#airingkasanpost) | **POST** /ai/ringkasan | Minta ringkasan baru (antrean; 202 lalu poll GET)
[**dasborGet**](KomandoApi.md#dasborget) | **GET** /dasbor | Ringkasan semua modul untuk lingkup pengguna
[**laporanRekapGet**](KomandoApi.md#laporanrekapget) | **GET** /laporan/rekap | Rekap relawan, posko, logistik, dapur per zona koordinasi / posko / haul; format json atau xlsx
[**pengumumanGet**](KomandoApi.md#pengumumanget) | **GET** /pengumuman | Pengumuman (draf &amp; terbit) sesuai lingkup
[**pengumumanIdPatch**](KomandoApi.md#pengumumanidpatch) | **PATCH** /pengumuman/{id} | Ubah draf / cabut
[**pengumumanIdTerbitkanPost**](KomandoApi.md#pengumumanidterbitkanpost) | **POST** /pengumuman/{id}/terbitkan | Terbitkan + push FCM. Sasaran publik: admin saja (gerbang manusia: konfirmasi ulang)
[**pengumumanPost**](KomandoApi.md#pengumumanpost) | **POST** /pengumuman | Buat draf pengumuman
[**petaGet**](KomandoApi.md#petaget) | **GET** /peta | Lapisan GeoJSON internal (posko, subposko, KP, jalur, persimpangan, posko kesehatan, dapur, penginapan, fasilitas, laporan aktif)
[**prediksiGet**](KomandoApi.md#prediksiget) | **GET** /prediksi | Prediksi tersimpan per objek
[**prediksiPost**](KomandoApi.md#prediksipost) | **POST** /prediksi | Hitung ulang prediksi dari data historis (admin; antrean)


# **aiRingkasanGet**
> AiRingkasanGet200Response aiRingkasanGet(haulId, page)

Ringkasan AI tersimpan (terbaru dulu)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final int page = 56; // int | 

try {
    final response = api.aiRingkasanGet(haulId, page);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->aiRingkasanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **page** | **int**|  | [optional] [default to 1]

### Return type

[**AiRingkasanGet200Response**](AiRingkasanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiRingkasanPost**
> AiRingkasanPost202Response aiRingkasanPost(aiRingkasanPostRequest)

Minta ringkasan baru (antrean; 202 lalu poll GET)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final AiRingkasanPostRequest aiRingkasanPostRequest = ; // AiRingkasanPostRequest | 

try {
    final response = api.aiRingkasanPost(aiRingkasanPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->aiRingkasanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiRingkasanPostRequest** | [**AiRingkasanPostRequest**](AiRingkasanPostRequest.md)|  | [optional] 

### Return type

[**AiRingkasanPost202Response**](AiRingkasanPost202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dasborGet**
> Dasbor dasborGet(haulId)

Ringkasan semua modul untuk lingkup pengguna

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.dasborGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->dasborGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**Dasbor**](Dasbor.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **laporanRekapGet**
> Rekap laporanRekapGet(haulId, kelompok, format)

Rekap relawan, posko, logistik, dapur per zona koordinasi / posko / haul; format json atau xlsx

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final String kelompok = kelompok_example; // String | 
final String format = format_example; // String | 

try {
    final response = api.laporanRekapGet(haulId, kelompok, format);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->laporanRekapGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **kelompok** | **String**|  | [optional] 
 **format** | **String**|  | [optional] [default to 'json']

### Return type

[**Rekap**](Rekap.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/vnd.openxmlformats-officedocument.spreadsheetml.sheet

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pengumumanGet**
> PengumumanGet200Response pengumumanGet(status, page, perPage)

Pengumuman (draf & terbit) sesuai lingkup

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String status = status_example; // String | 
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.pengumumanGet(status, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->pengumumanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**PengumumanGet200Response**](PengumumanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pengumumanIdPatch**
> Pengumuman pengumumanIdPatch(id, pengumumanInput)

Ubah draf / cabut

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PengumumanInput pengumumanInput = ; // PengumumanInput | 

try {
    final response = api.pengumumanIdPatch(id, pengumumanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->pengumumanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **pengumumanInput** | [**PengumumanInput**](PengumumanInput.md)|  | 

### Return type

[**Pengumuman**](Pengumuman.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pengumumanIdTerbitkanPost**
> Pengumuman pengumumanIdTerbitkanPost(id, pengumumanIdTerbitkanPostRequest)

Terbitkan + push FCM. Sasaran publik: admin saja (gerbang manusia: konfirmasi ulang)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PengumumanIdTerbitkanPostRequest pengumumanIdTerbitkanPostRequest = ; // PengumumanIdTerbitkanPostRequest | 

try {
    final response = api.pengumumanIdTerbitkanPost(id, pengumumanIdTerbitkanPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->pengumumanIdTerbitkanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **pengumumanIdTerbitkanPostRequest** | [**PengumumanIdTerbitkanPostRequest**](PengumumanIdTerbitkanPostRequest.md)|  | 

### Return type

[**Pengumuman**](Pengumuman.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pengumumanPost**
> Pengumuman pengumumanPost(pengumumanInput)

Buat draf pengumuman

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final PengumumanInput pengumumanInput = ; // PengumumanInput | 

try {
    final response = api.pengumumanPost(pengumumanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->pengumumanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **pengumumanInput** | [**PengumumanInput**](PengumumanInput.md)|  | 

### Return type

[**Pengumuman**](Pengumuman.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **petaGet**
> FeatureCollection petaGet(haulId, lapisan)

Lapisan GeoJSON internal (posko, subposko, KP, jalur, persimpangan, posko kesehatan, dapur, penginapan, fasilitas, laporan aktif)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final List<String> lapisan = ; // List<String> | 

try {
    final response = api.petaGet(haulId, lapisan);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->petaGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **lapisan** | [**List&lt;String&gt;**](String.md)|  | [optional] 

### Return type

[**FeatureCollection**](FeatureCollection.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/geo+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **prediksiGet**
> PrediksiGet200Response prediksiGet(haulId)

Prediksi tersimpan per objek

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.prediksiGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling KomandoApi->prediksiGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**PrediksiGet200Response**](PrediksiGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **prediksiPost**
> prediksiPost()

Hitung ulang prediksi dari data historis (admin; antrean)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getKomandoApi();

try {
    api.prediksiPost();
} catch on DioException (e) {
    print('Exception when calling KomandoApi->prediksiPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

