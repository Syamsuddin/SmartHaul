# smarthaul_api.model.Laporan

## Load the model package
```dart
import 'package:smarthaul_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**haulId** | **String** |  | [optional] 
**jenis** | [**JenisLaporan**](JenisLaporan.md) |  | 
**prioritas** | [**Prioritas**](Prioritas.md) |  | 
**status** | [**StatusLaporan**](StatusLaporan.md) |  | 
**lokasiTeks** | **String** |  | [optional] 
**geom** | [**Point**](Point.md) |  | [optional] 
**poskoId** | **String** |  | [optional] 
**deskripsi** | **String** |  | [optional] 
**sumber** | **String** |  | [optional] 
**pelaporNama** | **String** |  | [optional] 
**pelaporHp** | **String** | hanya admin/koord/relawan yang ditugaskan | [optional] 
**dataAnak** | [**LaporanDataAnak**](LaporanDataAnak.md) |  | [optional] 
**relawanId** | **String** |  | [optional] 
**pesanWaId** | **String** |  | [optional] 
**dibuatAt** | [**DateTime**](DateTime.md) |  | 
**ditugaskanAt** | [**DateTime**](DateTime.md) |  | [optional] 
**selesaiAt** | [**DateTime**](DateTime.md) |  | [optional] 
**catatan** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


