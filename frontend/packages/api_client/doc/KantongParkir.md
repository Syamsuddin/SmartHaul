# smarthaul_api.model.KantongParkir

## Load the model package
```dart
import 'package:smarthaul_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**haulId** | **String** |  | 
**kode** | **String** |  | 
**nama** | **String** |  | 
**zonaStikerId** | **String** |  | 
**persimpanganAksesId** | **String** |  | [optional] 
**geom** | [**Polygon**](Polygon.md) |  | [optional] 
**titik** | [**Point**](Point.md) |  | [optional] 
**jarakKm** | **num** |  | [optional] 
**shuttle** | **bool** |  | [optional] 
**idTimInduk** | **String** | id posko parkir di portal lama | [optional] 
**kapasitas** | [**KantongParkirKapasitas**](KantongParkirKapasitas.md) |  | 
**terisi** | [**KantongParkirKapasitas**](KantongParkirKapasitas.md) |  | 
**persenTerisi** | **int** |  | [optional] 
**aktif** | **bool** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


