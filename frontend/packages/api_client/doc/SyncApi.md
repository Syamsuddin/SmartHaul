# smarthaul_api.api.SyncApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**syncPullGet**](SyncApi.md#syncpullget) | **GET** /sync/pull | Perubahan data acuan &amp; penugasan sejak waktu x, untuk lingkup pengguna
[**syncPushPost**](SyncApi.md#syncpushpost) | **POST** /sync/push | Kirim antrean kejadian offline; tiap item idempoten per client_uuid


# **syncPullGet**
> SyncPullResponse syncPullGet(sejak, haulId)

Perubahan data acuan & penugasan sejak waktu x, untuk lingkup pengguna

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getSyncApi();
final DateTime sejak = 2013-10-20T19:20:30+01:00; // DateTime | 
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.syncPullGet(sejak, haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SyncApi->syncPullGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sejak** | **DateTime**|  | 
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**SyncPullResponse**](SyncPullResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **syncPushPost**
> SyncPushResponse syncPushPost(syncPushRequest)

Kirim antrean kejadian offline; tiap item idempoten per client_uuid

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getSyncApi();
final SyncPushRequest syncPushRequest = ; // SyncPushRequest | 

try {
    final response = api.syncPushPost(syncPushRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SyncApi->syncPushPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **syncPushRequest** | [**SyncPushRequest**](SyncPushRequest.md)|  | 

### Return type

[**SyncPushResponse**](SyncPushResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

