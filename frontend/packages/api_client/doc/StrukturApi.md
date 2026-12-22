# smarthaul_api.api.StrukturApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**dataHistorisGet**](StrukturApi.md#datahistorisget) | **GET** /data-historis | Angka haul sebelumnya per metrik
[**dataHistorisIdPatch**](StrukturApi.md#datahistorisidpatch) | **PATCH** /data-historis/{id} | Koreksi angka historis
[**dataHistorisPost**](StrukturApi.md#datahistorispost) | **POST** /data-historis | Tambah angka historis (admin)
[**haulGet**](StrukturApi.md#haulget) | **GET** /haul | Daftar periode haul (pelaksanaan)
[**haulIdPatch**](StrukturApi.md#haulidpatch) | **PATCH** /haul/{id} | Ubah periode haul / tetapkan aktif
[**haulPost**](StrukturApi.md#haulpost) | **POST** /haul | Buat periode haul (admin)
[**organisasiGet**](StrukturApi.md#organisasiget) | **GET** /organisasi | Daftar organisasi mitra
[**organisasiIdPatch**](StrukturApi.md#organisasiidpatch) | **PATCH** /organisasi/{id} | Ubah / nonaktifkan organisasi
[**organisasiPost**](StrukturApi.md#organisasipost) | **POST** /organisasi | Tambah organisasi mitra (admin)
[**penggunaGet**](StrukturApi.md#penggunaget) | **GET** /pengguna | Daftar akun (admin semua; koord zonanya)
[**penggunaIdPatch**](StrukturApi.md#penggunaidpatch) | **PATCH** /pengguna/{id} | Ubah peran / modul / aktif
[**penggunaPost**](StrukturApi.md#penggunapost) | **POST** /pengguna | Buat akun &amp; peran
[**poskoGet**](StrukturApi.md#poskoget) | **GET** /posko | Posko per zona koordinasi
[**poskoIdPatch**](StrukturApi.md#poskoidpatch) | **PATCH** /posko/{id} | Ubah / nonaktifkan posko
[**poskoPost**](StrukturApi.md#poskopost) | **POST** /posko | Tambah posko (admin, koord zonanya)
[**subposkoGet**](StrukturApi.md#subposkoget) | **GET** /subposko | Subposko di bawah posko
[**subposkoIdPatch**](StrukturApi.md#subposkoidpatch) | **PATCH** /subposko/{id} | Ubah / nonaktifkan subposko
[**subposkoPost**](StrukturApi.md#subposkopost) | **POST** /subposko | Tambah subposko (admin, koord zonanya)
[**wilayahGet**](StrukturApi.md#wilayahget) | **GET** /wilayah | Master kecamatan dan desa/kelurahan
[**zonaKoordinasiGet**](StrukturApi.md#zonakoordinasiget) | **GET** /zona-koordinasi | Zona koordinasi (nomor, frekuensi, area) per haul
[**zonaKoordinasiIdPatch**](StrukturApi.md#zonakoordinasiidpatch) | **PATCH** /zona-koordinasi/{id} | Ubah zona koordinasi
[**zonaKoordinasiPost**](StrukturApi.md#zonakoordinasipost) | **POST** /zona-koordinasi | Tambah zona koordinasi (admin)


# **dataHistorisGet**
> DataHistorisGet200Response dataHistorisGet(haulId)

Angka haul sebelumnya per metrik

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.dataHistorisGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->dataHistorisGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**DataHistorisGet200Response**](DataHistorisGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dataHistorisIdPatch**
> dataHistorisIdPatch(id, dataHistorisInput)

Koreksi angka historis

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final DataHistorisInput dataHistorisInput = ; // DataHistorisInput | 

try {
    api.dataHistorisIdPatch(id, dataHistorisInput);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->dataHistorisIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **dataHistorisInput** | [**DataHistorisInput**](DataHistorisInput.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dataHistorisPost**
> dataHistorisPost(dataHistorisInput)

Tambah angka historis (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final DataHistorisInput dataHistorisInput = ; // DataHistorisInput | 

try {
    api.dataHistorisPost(dataHistorisInput);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->dataHistorisPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dataHistorisInput** | [**DataHistorisInput**](DataHistorisInput.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **haulGet**
> HaulGet200Response haulGet()

Daftar periode haul (pelaksanaan)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();

try {
    final response = api.haulGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->haulGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HaulGet200Response**](HaulGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **haulIdPatch**
> Haul haulIdPatch(id, haulInput)

Ubah periode haul / tetapkan aktif

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final HaulInput haulInput = ; // HaulInput | 

try {
    final response = api.haulIdPatch(id, haulInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->haulIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **haulInput** | [**HaulInput**](HaulInput.md)|  | 

### Return type

[**Haul**](Haul.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **haulPost**
> Haul haulPost(haulInput)

Buat periode haul (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final HaulInput haulInput = ; // HaulInput | 

try {
    final response = api.haulPost(haulInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->haulPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulInput** | [**HaulInput**](HaulInput.md)|  | 

### Return type

[**Haul**](Haul.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **organisasiGet**
> InlineObject organisasiGet(page, perPage, q)

Daftar organisasi mitra

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final int page = 56; // int | 
final int perPage = 56; // int | 
final String q = q_example; // String | pencarian teks

try {
    final response = api.organisasiGet(page, perPage, q);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->organisasiGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]
 **q** | **String**| pencarian teks | [optional] 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **organisasiIdPatch**
> Organisasi organisasiIdPatch(id, organisasiInput)

Ubah / nonaktifkan organisasi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final OrganisasiInput organisasiInput = ; // OrganisasiInput | 

try {
    final response = api.organisasiIdPatch(id, organisasiInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->organisasiIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **organisasiInput** | [**OrganisasiInput**](OrganisasiInput.md)|  | 

### Return type

[**Organisasi**](Organisasi.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **organisasiPost**
> Organisasi organisasiPost(organisasiInput)

Tambah organisasi mitra (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final OrganisasiInput organisasiInput = ; // OrganisasiInput | 

try {
    final response = api.organisasiPost(organisasiInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->organisasiPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organisasiInput** | [**OrganisasiInput**](OrganisasiInput.md)|  | 

### Return type

[**Organisasi**](Organisasi.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penggunaGet**
> InlineObject1 penggunaGet(page, perPage, q)

Daftar akun (admin semua; koord zonanya)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final int page = 56; // int | 
final int perPage = 56; // int | 
final String q = q_example; // String | pencarian teks

try {
    final response = api.penggunaGet(page, perPage, q);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->penggunaGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]
 **q** | **String**| pencarian teks | [optional] 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penggunaIdPatch**
> Pengguna penggunaIdPatch(id, penggunaInput)

Ubah peran / modul / aktif

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PenggunaInput penggunaInput = ; // PenggunaInput | 

try {
    final response = api.penggunaIdPatch(id, penggunaInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->penggunaIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **penggunaInput** | [**PenggunaInput**](PenggunaInput.md)|  | 

### Return type

[**Pengguna**](Pengguna.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penggunaPost**
> Pengguna penggunaPost(penggunaInput)

Buat akun & peran

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final PenggunaInput penggunaInput = ; // PenggunaInput | 

try {
    final response = api.penggunaPost(penggunaInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->penggunaPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **penggunaInput** | [**PenggunaInput**](PenggunaInput.md)|  | 

### Return type

[**Pengguna**](Pengguna.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoGet**
> PoskoGet200Response poskoGet(haulId, zonaKoordinasiId, q, page, perPage)

Posko per zona koordinasi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final String zonaKoordinasiId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String q = q_example; // String | pencarian teks
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.poskoGet(haulId, zonaKoordinasiId, q, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->poskoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **zonaKoordinasiId** | **String**|  | [optional] 
 **q** | **String**| pencarian teks | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**PoskoGet200Response**](PoskoGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoIdPatch**
> Posko poskoIdPatch(id, poskoInput)

Ubah / nonaktifkan posko

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PoskoInput poskoInput = ; // PoskoInput | 

try {
    final response = api.poskoIdPatch(id, poskoInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->poskoIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **poskoInput** | [**PoskoInput**](PoskoInput.md)|  | 

### Return type

[**Posko**](Posko.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoPost**
> Posko poskoPost(poskoInput)

Tambah posko (admin, koord zonanya)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final PoskoInput poskoInput = ; // PoskoInput | 

try {
    final response = api.poskoPost(poskoInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->poskoPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **poskoInput** | [**PoskoInput**](PoskoInput.md)|  | 

### Return type

[**Posko**](Posko.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **subposkoGet**
> SubposkoGet200Response subposkoGet(poskoId, q, page, perPage)

Subposko di bawah posko

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String poskoId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String q = q_example; // String | pencarian teks
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.subposkoGet(poskoId, q, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->subposkoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **poskoId** | **String**|  | [optional] 
 **q** | **String**| pencarian teks | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**SubposkoGet200Response**](SubposkoGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **subposkoIdPatch**
> Subposko subposkoIdPatch(id, subposkoInput)

Ubah / nonaktifkan subposko

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SubposkoInput subposkoInput = ; // SubposkoInput | 

try {
    final response = api.subposkoIdPatch(id, subposkoInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->subposkoIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **subposkoInput** | [**SubposkoInput**](SubposkoInput.md)|  | 

### Return type

[**Subposko**](Subposko.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **subposkoPost**
> Subposko subposkoPost(subposkoInput)

Tambah subposko (admin, koord zonanya)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final SubposkoInput subposkoInput = ; // SubposkoInput | 

try {
    final response = api.subposkoPost(subposkoInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->subposkoPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subposkoInput** | [**SubposkoInput**](SubposkoInput.md)|  | 

### Return type

[**Subposko**](Subposko.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **wilayahGet**
> WilayahGet200Response wilayahGet(kecamatanId, q)

Master kecamatan dan desa/kelurahan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String kecamatanId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String q = q_example; // String | pencarian teks

try {
    final response = api.wilayahGet(kecamatanId, q);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->wilayahGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kecamatanId** | **String**|  | [optional] 
 **q** | **String**| pencarian teks | [optional] 

### Return type

[**WilayahGet200Response**](WilayahGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **zonaKoordinasiGet**
> ZonaKoordinasiGet200Response zonaKoordinasiGet(haulId)

Zona koordinasi (nomor, frekuensi, area) per haul

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.zonaKoordinasiGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->zonaKoordinasiGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**ZonaKoordinasiGet200Response**](ZonaKoordinasiGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **zonaKoordinasiIdPatch**
> ZonaKoordinasi zonaKoordinasiIdPatch(id, zonaKoordinasiInput)

Ubah zona koordinasi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ZonaKoordinasiInput zonaKoordinasiInput = ; // ZonaKoordinasiInput | 

try {
    final response = api.zonaKoordinasiIdPatch(id, zonaKoordinasiInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->zonaKoordinasiIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **zonaKoordinasiInput** | [**ZonaKoordinasiInput**](ZonaKoordinasiInput.md)|  | 

### Return type

[**ZonaKoordinasi**](ZonaKoordinasi.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **zonaKoordinasiPost**
> ZonaKoordinasi zonaKoordinasiPost(zonaKoordinasiInput)

Tambah zona koordinasi (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getStrukturApi();
final ZonaKoordinasiInput zonaKoordinasiInput = ; // ZonaKoordinasiInput | 

try {
    final response = api.zonaKoordinasiPost(zonaKoordinasiInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling StrukturApi->zonaKoordinasiPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **zonaKoordinasiInput** | [**ZonaKoordinasiInput**](ZonaKoordinasiInput.md)|  | 

### Return type

[**ZonaKoordinasi**](ZonaKoordinasi.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

