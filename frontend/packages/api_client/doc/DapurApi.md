# smarthaul_api.api.DapurApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**dapurGet**](DapurApi.md#dapurget) | **GET** /dapur | Dapur umum per organisasi
[**dapurIdPatch**](DapurApi.md#dapuridpatch) | **PATCH** /dapur/{id} | Ubah dapur
[**dapurIdProduksiPost**](DapurApi.md#dapuridproduksipost) | **POST** /dapur/{id}/produksi | Porsi dimasak &amp; disalurkan (idempoten per client_uuid)
[**dapurPost**](DapurApi.md#dapurpost) | **POST** /dapur | Tambah dapur


# **dapurGet**
> DapurGet200Response dapurGet(haulId)

Dapur umum per organisasi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getDapurApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.dapurGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DapurApi->dapurGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**DapurGet200Response**](DapurGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dapurIdPatch**
> Dapur dapurIdPatch(id, dapurInput)

Ubah dapur

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getDapurApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final DapurInput dapurInput = ; // DapurInput | 

try {
    final response = api.dapurIdPatch(id, dapurInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DapurApi->dapurIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **dapurInput** | [**DapurInput**](DapurInput.md)|  | 

### Return type

[**Dapur**](Dapur.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dapurIdProduksiPost**
> Dapur dapurIdProduksiPost(id, produksiDapurInput)

Porsi dimasak & disalurkan (idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getDapurApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProduksiDapurInput produksiDapurInput = ; // ProduksiDapurInput | 

try {
    final response = api.dapurIdProduksiPost(id, produksiDapurInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DapurApi->dapurIdProduksiPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **produksiDapurInput** | [**ProduksiDapurInput**](ProduksiDapurInput.md)|  | 

### Return type

[**Dapur**](Dapur.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dapurPost**
> Dapur dapurPost(dapurInput)

Tambah dapur

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getDapurApi();
final DapurInput dapurInput = ; // DapurInput | 

try {
    final response = api.dapurPost(dapurInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DapurApi->dapurPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dapurInput** | [**DapurInput**](DapurInput.md)|  | 

### Return type

[**Dapur**](Dapur.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

