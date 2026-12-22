# smarthaul_api.api.PublikApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**publikChatPost**](PublikApi.md#publikchatpost) | **POST** /publik/chat | Chatbot jemaah; rate limit per IP; jawaban hanya dari snapshot &amp; FAQ resmi
[**publikSnapshotGet**](PublikApi.md#publiksnapshotget) | **GET** /publik/snapshot | JSON publik ber-cache 30–60 detik: KP tersedia per zona stiker, rute per stiker, posko/subposko/penginapan/posko kesehatan (kolom tampilan saja), pengumuman terbit


# **publikChatPost**
> PublikChatPost200Response publikChatPost(publikChatPostRequest)

Chatbot jemaah; rate limit per IP; jawaban hanya dari snapshot & FAQ resmi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getPublikApi();
final PublikChatPostRequest publikChatPostRequest = ; // PublikChatPostRequest | 

try {
    final response = api.publikChatPost(publikChatPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PublikApi->publikChatPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **publikChatPostRequest** | [**PublikChatPostRequest**](PublikChatPostRequest.md)|  | 

### Return type

[**PublikChatPost200Response**](PublikChatPost200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **publikSnapshotGet**
> SnapshotPublik publikSnapshotGet()

JSON publik ber-cache 30–60 detik: KP tersedia per zona stiker, rute per stiker, posko/subposko/penginapan/posko kesehatan (kolom tampilan saja), pengumuman terbit

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getPublikApi();

try {
    final response = api.publikSnapshotGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PublikApi->publikSnapshotGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**SnapshotPublik**](SnapshotPublik.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

