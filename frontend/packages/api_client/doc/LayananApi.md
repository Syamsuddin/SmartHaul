# smarthaul_api.api.LayananApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**fasilitasKebersihanGet**](LayananApi.md#fasilitaskebersihanget) | **GET** /fasilitas-kebersihan | Toilet, air wudhu, TPS + kondisi
[**fasilitasKebersihanIdPatch**](LayananApi.md#fasilitaskebersihanidpatch) | **PATCH** /fasilitas-kebersihan/{id} | Ubah kondisi (petugas, relawan) atau data (admin)
[**fasilitasKebersihanPost**](LayananApi.md#fasilitaskebersihanpost) | **POST** /fasilitas-kebersihan | Tambah fasilitas
[**penginapanGet**](LayananApi.md#penginapanget) | **GET** /penginapan | Penginapan &amp; status
[**penginapanIdPatch**](LayananApi.md#penginapanidpatch) | **PATCH** /penginapan/{id} | Ubah penginapan / status tersedia-penuh
[**penginapanPost**](LayananApi.md#penginapanpost) | **POST** /penginapan | Tambah penginapan
[**poskoKesehatanGet**](LayananApi.md#poskokesehatanget) | **GET** /posko-kesehatan | Posko kesehatan, nakes, ambulans
[**poskoKesehatanIdKunjunganPost**](LayananApi.md#poskokesehatanidkunjunganpost) | **POST** /posko-kesehatan/{id}/kunjungan | Kunjungan agregat per jam (tanpa nama pasien; idempoten per client_uuid)
[**poskoKesehatanIdPatch**](LayananApi.md#poskokesehatanidpatch) | **PATCH** /posko-kesehatan/{id} | Ubah posko kesehatan
[**poskoKesehatanPost**](LayananApi.md#poskokesehatanpost) | **POST** /posko-kesehatan | Tambah posko kesehatan


# **fasilitasKebersihanGet**
> FasilitasKebersihanGet200Response fasilitasKebersihanGet(haulId, jenis)

Toilet, air wudhu, TPS + kondisi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final JenisFasilitas jenis = ; // JenisFasilitas | 

try {
    final response = api.fasilitasKebersihanGet(haulId, jenis);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->fasilitasKebersihanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **jenis** | [**JenisFasilitas**](.md)|  | [optional] 

### Return type

[**FasilitasKebersihanGet200Response**](FasilitasKebersihanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **fasilitasKebersihanIdPatch**
> FasilitasKebersihan fasilitasKebersihanIdPatch(id, fasilitasKebersihanInput)

Ubah kondisi (petugas, relawan) atau data (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final FasilitasKebersihanInput fasilitasKebersihanInput = ; // FasilitasKebersihanInput | 

try {
    final response = api.fasilitasKebersihanIdPatch(id, fasilitasKebersihanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->fasilitasKebersihanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **fasilitasKebersihanInput** | [**FasilitasKebersihanInput**](FasilitasKebersihanInput.md)|  | 

### Return type

[**FasilitasKebersihan**](FasilitasKebersihan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **fasilitasKebersihanPost**
> FasilitasKebersihan fasilitasKebersihanPost(fasilitasKebersihanInput)

Tambah fasilitas

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final FasilitasKebersihanInput fasilitasKebersihanInput = ; // FasilitasKebersihanInput | 

try {
    final response = api.fasilitasKebersihanPost(fasilitasKebersihanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->fasilitasKebersihanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fasilitasKebersihanInput** | [**FasilitasKebersihanInput**](FasilitasKebersihanInput.md)|  | 

### Return type

[**FasilitasKebersihan**](FasilitasKebersihan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penginapanGet**
> PenginapanGet200Response penginapanGet(haulId)

Penginapan & status

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.penginapanGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->penginapanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**PenginapanGet200Response**](PenginapanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penginapanIdPatch**
> Penginapan penginapanIdPatch(id, penginapanInput)

Ubah penginapan / status tersedia-penuh

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PenginapanInput penginapanInput = ; // PenginapanInput | 

try {
    final response = api.penginapanIdPatch(id, penginapanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->penginapanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **penginapanInput** | [**PenginapanInput**](PenginapanInput.md)|  | 

### Return type

[**Penginapan**](Penginapan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **penginapanPost**
> Penginapan penginapanPost(penginapanInput)

Tambah penginapan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final PenginapanInput penginapanInput = ; // PenginapanInput | 

try {
    final response = api.penginapanPost(penginapanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->penginapanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **penginapanInput** | [**PenginapanInput**](PenginapanInput.md)|  | 

### Return type

[**Penginapan**](Penginapan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoKesehatanGet**
> PoskoKesehatanGet200Response poskoKesehatanGet(haulId)

Posko kesehatan, nakes, ambulans

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.poskoKesehatanGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->poskoKesehatanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**PoskoKesehatanGet200Response**](PoskoKesehatanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoKesehatanIdKunjunganPost**
> poskoKesehatanIdKunjunganPost(id, kunjunganInput)

Kunjungan agregat per jam (tanpa nama pasien; idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final KunjunganInput kunjunganInput = ; // KunjunganInput | 

try {
    api.poskoKesehatanIdKunjunganPost(id, kunjunganInput);
} catch on DioException (e) {
    print('Exception when calling LayananApi->poskoKesehatanIdKunjunganPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **kunjunganInput** | [**KunjunganInput**](KunjunganInput.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoKesehatanIdPatch**
> PoskoKesehatan poskoKesehatanIdPatch(id, poskoKesehatanInput)

Ubah posko kesehatan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PoskoKesehatanInput poskoKesehatanInput = ; // PoskoKesehatanInput | 

try {
    final response = api.poskoKesehatanIdPatch(id, poskoKesehatanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->poskoKesehatanIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **poskoKesehatanInput** | [**PoskoKesehatanInput**](PoskoKesehatanInput.md)|  | 

### Return type

[**PoskoKesehatan**](PoskoKesehatan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **poskoKesehatanPost**
> PoskoKesehatan poskoKesehatanPost(poskoKesehatanInput)

Tambah posko kesehatan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLayananApi();
final PoskoKesehatanInput poskoKesehatanInput = ; // PoskoKesehatanInput | 

try {
    final response = api.poskoKesehatanPost(poskoKesehatanInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LayananApi->poskoKesehatanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **poskoKesehatanInput** | [**PoskoKesehatanInput**](PoskoKesehatanInput.md)|  | 

### Return type

[**PoskoKesehatan**](PoskoKesehatan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

