# smarthaul_api.api.LogistikApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**barangGet**](LogistikApi.md#barangget) | **GET** /barang | Barang, ambang, stok turunan
[**barangIdPatch**](LogistikApi.md#barangidpatch) | **PATCH** /barang/{id} | Ubah barang / ambang / nonaktifkan
[**barangPost**](LogistikApi.md#barangpost) | **POST** /barang | Tambah barang
[**mutasiLogistikGet**](LogistikApi.md#mutasilogistikget) | **GET** /mutasi-logistik | Riwayat masuk/keluar
[**mutasiLogistikPost**](LogistikApi.md#mutasilogistikpost) | **POST** /mutasi-logistik | Catat barang masuk/keluar (idempoten per client_uuid)


# **barangGet**
> BarangGet200Response barangGet(haulId, organisasiId, q, page, perPage)

Barang, ambang, stok turunan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLogistikApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final String organisasiId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String q = q_example; // String | pencarian teks
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.barangGet(haulId, organisasiId, q, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LogistikApi->barangGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **organisasiId** | **String**|  | [optional] 
 **q** | **String**| pencarian teks | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**BarangGet200Response**](BarangGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **barangIdPatch**
> Barang barangIdPatch(id, barangInput)

Ubah barang / ambang / nonaktifkan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLogistikApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final BarangInput barangInput = ; // BarangInput | 

try {
    final response = api.barangIdPatch(id, barangInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LogistikApi->barangIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **barangInput** | [**BarangInput**](BarangInput.md)|  | 

### Return type

[**Barang**](Barang.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **barangPost**
> Barang barangPost(barangInput)

Tambah barang

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLogistikApi();
final BarangInput barangInput = ; // BarangInput | 

try {
    final response = api.barangPost(barangInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LogistikApi->barangPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **barangInput** | [**BarangInput**](BarangInput.md)|  | 

### Return type

[**Barang**](Barang.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mutasiLogistikGet**
> MutasiLogistikGet200Response mutasiLogistikGet(barangId, page, perPage)

Riwayat masuk/keluar

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLogistikApi();
final String barangId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | 
final int perPage = 56; // int | 

try {
    final response = api.mutasiLogistikGet(barangId, page, perPage);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LogistikApi->mutasiLogistikGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **barangId** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 1]
 **perPage** | **int**|  | [optional] [default to 50]

### Return type

[**MutasiLogistikGet200Response**](MutasiLogistikGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mutasiLogistikPost**
> MutasiLogistik mutasiLogistikPost(mutasiLogistikInput)

Catat barang masuk/keluar (idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLogistikApi();
final MutasiLogistikInput mutasiLogistikInput = ; // MutasiLogistikInput | 

try {
    final response = api.mutasiLogistikPost(mutasiLogistikInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LogistikApi->mutasiLogistikPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mutasiLogistikInput** | [**MutasiLogistikInput**](MutasiLogistikInput.md)|  | 

### Return type

[**MutasiLogistik**](MutasiLogistik.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

