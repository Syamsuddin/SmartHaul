# smarthaul_api.api.AuthApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**authLoginPost**](AuthApi.md#authloginpost) | **POST** /auth/login | Masuk, terbitkan token Sanctum
[**authLogoutPost**](AuthApi.md#authlogoutpost) | **POST** /auth/logout | Cabut token aktif
[**meGet**](AuthApi.md#meget) | **GET** /me | Profil, peran, modul, lingkup zona koordinasi


# **authLoginPost**
> LoginResponse authLoginPost(loginRequest)

Masuk, terbitkan token Sanctum

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getAuthApi();
final LoginRequest loginRequest = ; // LoginRequest | 

try {
    final response = api.authLoginPost(loginRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authLoginPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginRequest** | [**LoginRequest**](LoginRequest.md)|  | 

### Return type

[**LoginResponse**](LoginResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authLogoutPost**
> authLogoutPost()

Cabut token aktif

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getAuthApi();

try {
    api.authLogoutPost();
} catch on DioException (e) {
    print('Exception when calling AuthApi->authLogoutPost: $e\n');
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
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meGet**
> Pengguna meGet()

Profil, peran, modul, lingkup zona koordinasi

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getAuthApi();

try {
    final response = api.meGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->meGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**Pengguna**](Pengguna.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

