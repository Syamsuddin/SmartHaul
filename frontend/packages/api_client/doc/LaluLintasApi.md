# smarthaul_api.api.LaluLintasApi

## Load the API package
```dart
import 'package:smarthaul_api/api.dart';
```

All URIs are relative to *http://localhost:8000/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**jalurGet**](LaluLintasApi.md#jalurget) | **GET** /jalur | Ruas antara dua P (GeoJSON LineString) + kondisi terakhir
[**jalurIdKondisiPost**](LaluLintasApi.md#jaluridkondisipost) | **POST** /jalur/{id}/kondisi | Lapor kondisi jalur (petugas, relawan, koord; idempoten per client_uuid)
[**jalurIdPatch**](LaluLintasApi.md#jaluridpatch) | **PATCH** /jalur/{id} | Ubah jalur
[**jalurPost**](LaluLintasApi.md#jalurpost) | **POST** /jalur | Tambah jalur (admin)
[**kantongParkirGet**](LaluLintasApi.md#kantongparkirget) | **GET** /kantong-parkir | Data KP, kapasitas Bus/R4/R2, terisi turunan
[**kantongParkirIdMutasiPost**](LaluLintasApi.md#kantongparkiridmutasipost) | **POST** /kantong-parkir/{id}/mutasi | Kendaraan masuk/keluar per jenis &amp; stiker terlihat (idempoten per client_uuid)
[**kantongParkirIdPatch**](LaluLintasApi.md#kantongparkiridpatch) | **PATCH** /kantong-parkir/{id} | Ubah KP / kapasitas / nonaktifkan
[**kantongParkirPost**](LaluLintasApi.md#kantongparkirpost) | **POST** /kantong-parkir | Tambah KP (admin)
[**persimpanganGet**](LaluLintasApi.md#persimpanganget) | **GET** /persimpangan | Titik sambung jalur utama (GeoJSON Point)
[**persimpanganIdPatch**](LaluLintasApi.md#persimpanganidpatch) | **PATCH** /persimpangan/{id} | Ubah persimpangan
[**persimpanganPost**](LaluLintasApi.md#persimpanganpost) | **POST** /persimpangan | Tambah persimpangan (admin)
[**rekapKendaraanGet**](LaluLintasApi.md#rekapkendaraanget) | **GET** /rekap-kendaraan | Bus/R4/R2 per zona stiker, per KP, per fase
[**ruteGet**](LaluLintasApi.md#ruteget) | **GET** /rute | Rute resmi per fase &amp; zona stiker
[**ruteIdJalurPut**](LaluLintasApi.md#ruteidjalurput) | **PUT** /rute/{id}/jalur | Simpan urutan jalur rute; server menolak bila ruas tidak bersambung
[**ruteIdPatch**](LaluLintasApi.md#ruteidpatch) | **PATCH** /rute/{id} | Ubah rute / masa berlaku
[**rutePost**](LaluLintasApi.md#rutepost) | **POST** /rute | Buat rute resmi dengan dasar surat (admin)
[**zonaStikerGet**](LaluLintasApi.md#zonastikerget) | **GET** /zona-stiker | Warna stiker &amp; cakupan asal per haul
[**zonaStikerIdPatch**](LaluLintasApi.md#zonastikeridpatch) | **PATCH** /zona-stiker/{id} | Ubah cakupan zona stiker
[**zonaStikerPost**](LaluLintasApi.md#zonastikerpost) | **POST** /zona-stiker | Tambah zona stiker (admin)


# **jalurGet**
> JalurGet200Response jalurGet()

Ruas antara dua P (GeoJSON LineString) + kondisi terakhir

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();

try {
    final response = api.jalurGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->jalurGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**JalurGet200Response**](JalurGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **jalurIdKondisiPost**
> KondisiJalur jalurIdKondisiPost(id, kondisiJalurInput)

Lapor kondisi jalur (petugas, relawan, koord; idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final KondisiJalurInput kondisiJalurInput = ; // KondisiJalurInput | 

try {
    final response = api.jalurIdKondisiPost(id, kondisiJalurInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->jalurIdKondisiPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **kondisiJalurInput** | [**KondisiJalurInput**](KondisiJalurInput.md)|  | 

### Return type

[**KondisiJalur**](KondisiJalur.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **jalurIdPatch**
> Jalur jalurIdPatch(id, jalurInput)

Ubah jalur

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final JalurInput jalurInput = ; // JalurInput | 

try {
    final response = api.jalurIdPatch(id, jalurInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->jalurIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **jalurInput** | [**JalurInput**](JalurInput.md)|  | 

### Return type

[**Jalur**](Jalur.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **jalurPost**
> Jalur jalurPost(jalurInput)

Tambah jalur (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final JalurInput jalurInput = ; // JalurInput | 

try {
    final response = api.jalurPost(jalurInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->jalurPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jalurInput** | [**JalurInput**](JalurInput.md)|  | 

### Return type

[**Jalur**](Jalur.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **kantongParkirGet**
> KantongParkirGet200Response kantongParkirGet(haulId, zonaStikerId)

Data KP, kapasitas Bus/R4/R2, terisi turunan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final String zonaStikerId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.kantongParkirGet(haulId, zonaStikerId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->kantongParkirGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **zonaStikerId** | **String**|  | [optional] 

### Return type

[**KantongParkirGet200Response**](KantongParkirGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **kantongParkirIdMutasiPost**
> KantongParkir kantongParkirIdMutasiPost(id, mutasiParkirInput)

Kendaraan masuk/keluar per jenis & stiker terlihat (idempoten per client_uuid)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MutasiParkirInput mutasiParkirInput = ; // MutasiParkirInput | 

try {
    final response = api.kantongParkirIdMutasiPost(id, mutasiParkirInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->kantongParkirIdMutasiPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **mutasiParkirInput** | [**MutasiParkirInput**](MutasiParkirInput.md)|  | 

### Return type

[**KantongParkir**](KantongParkir.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **kantongParkirIdPatch**
> KantongParkir kantongParkirIdPatch(id, kantongParkirInput)

Ubah KP / kapasitas / nonaktifkan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final KantongParkirInput kantongParkirInput = ; // KantongParkirInput | 

try {
    final response = api.kantongParkirIdPatch(id, kantongParkirInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->kantongParkirIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **kantongParkirInput** | [**KantongParkirInput**](KantongParkirInput.md)|  | 

### Return type

[**KantongParkir**](KantongParkir.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **kantongParkirPost**
> KantongParkir kantongParkirPost(kantongParkirInput)

Tambah KP (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final KantongParkirInput kantongParkirInput = ; // KantongParkirInput | 

try {
    final response = api.kantongParkirPost(kantongParkirInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->kantongParkirPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kantongParkirInput** | [**KantongParkirInput**](KantongParkirInput.md)|  | 

### Return type

[**KantongParkir**](KantongParkir.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **persimpanganGet**
> PersimpanganGet200Response persimpanganGet()

Titik sambung jalur utama (GeoJSON Point)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();

try {
    final response = api.persimpanganGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->persimpanganGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**PersimpanganGet200Response**](PersimpanganGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **persimpanganIdPatch**
> Persimpangan persimpanganIdPatch(id, persimpanganInput)

Ubah persimpangan

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PersimpanganInput persimpanganInput = ; // PersimpanganInput | 

try {
    final response = api.persimpanganIdPatch(id, persimpanganInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->persimpanganIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **persimpanganInput** | [**PersimpanganInput**](PersimpanganInput.md)|  | 

### Return type

[**Persimpangan**](Persimpangan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **persimpanganPost**
> Persimpangan persimpanganPost(persimpanganInput)

Tambah persimpangan (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final PersimpanganInput persimpanganInput = ; // PersimpanganInput | 

try {
    final response = api.persimpanganPost(persimpanganInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->persimpanganPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **persimpanganInput** | [**PersimpanganInput**](PersimpanganInput.md)|  | 

### Return type

[**Persimpangan**](Persimpangan.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rekapKendaraanGet**
> RekapKendaraanGet200Response rekapKendaraanGet(haulId, fase, kelompok)

Bus/R4/R2 per zona stiker, per KP, per fase

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final Fase fase = ; // Fase | 
final String kelompok = kelompok_example; // String | 

try {
    final response = api.rekapKendaraanGet(haulId, fase, kelompok);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->rekapKendaraanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **fase** | [**Fase**](.md)|  | [optional] 
 **kelompok** | **String**|  | [optional] 

### Return type

[**RekapKendaraanGet200Response**](RekapKendaraanGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ruteGet**
> RuteGet200Response ruteGet(haulId, fase, zonaStikerId)

Rute resmi per fase & zona stiker

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif
final Fase fase = ; // Fase | 
final String zonaStikerId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.ruteGet(haulId, fase, zonaStikerId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->ruteGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 
 **fase** | [**Fase**](.md)|  | [optional] 
 **zonaStikerId** | **String**|  | [optional] 

### Return type

[**RuteGet200Response**](RuteGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ruteIdJalurPut**
> Rute ruteIdJalurPut(id, ruteIdJalurPutRequest)

Simpan urutan jalur rute; server menolak bila ruas tidak bersambung

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RuteIdJalurPutRequest ruteIdJalurPutRequest = ; // RuteIdJalurPutRequest | 

try {
    final response = api.ruteIdJalurPut(id, ruteIdJalurPutRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->ruteIdJalurPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **ruteIdJalurPutRequest** | [**RuteIdJalurPutRequest**](RuteIdJalurPutRequest.md)|  | 

### Return type

[**Rute**](Rute.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ruteIdPatch**
> Rute ruteIdPatch(id, ruteInput)

Ubah rute / masa berlaku

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RuteInput ruteInput = ; // RuteInput | 

try {
    final response = api.ruteIdPatch(id, ruteInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->ruteIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **ruteInput** | [**RuteInput**](RuteInput.md)|  | 

### Return type

[**Rute**](Rute.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rutePost**
> Rute rutePost(ruteInput)

Buat rute resmi dengan dasar surat (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final RuteInput ruteInput = ; // RuteInput | 

try {
    final response = api.rutePost(ruteInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->rutePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ruteInput** | [**RuteInput**](RuteInput.md)|  | 

### Return type

[**Rute**](Rute.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **zonaStikerGet**
> ZonaStikerGet200Response zonaStikerGet(haulId)

Warna stiker & cakupan asal per haul

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String haulId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | default = haul aktif

try {
    final response = api.zonaStikerGet(haulId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->zonaStikerGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **haulId** | **String**| default = haul aktif | [optional] 

### Return type

[**ZonaStikerGet200Response**](ZonaStikerGet200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **zonaStikerIdPatch**
> ZonaStiker zonaStikerIdPatch(id, zonaStikerInput)

Ubah cakupan zona stiker

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ZonaStikerInput zonaStikerInput = ; // ZonaStikerInput | 

try {
    final response = api.zonaStikerIdPatch(id, zonaStikerInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->zonaStikerIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **zonaStikerInput** | [**ZonaStikerInput**](ZonaStikerInput.md)|  | 

### Return type

[**ZonaStiker**](ZonaStiker.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **zonaStikerPost**
> ZonaStiker zonaStikerPost(zonaStikerInput)

Tambah zona stiker (admin)

### Example
```dart
import 'package:smarthaul_api/api.dart';

final api = SmarthaulApi().getLaluLintasApi();
final ZonaStikerInput zonaStikerInput = ; // ZonaStikerInput | 

try {
    final response = api.zonaStikerPost(zonaStikerInput);
    print(response);
} catch on DioException (e) {
    print('Exception when calling LaluLintasApi->zonaStikerPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **zonaStikerInput** | [**ZonaStikerInput**](ZonaStikerInput.md)|  | 

### Return type

[**ZonaStiker**](ZonaStiker.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

