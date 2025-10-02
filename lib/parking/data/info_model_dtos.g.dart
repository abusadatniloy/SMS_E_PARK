// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'info_model_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InfoDTOImpl _$$InfoDTOImplFromJson(Map<String, dynamic> json) =>
    _$InfoDTOImpl(
      pinNo: json['PinNo'] as String,
      pinId: (json['PinId'] as num).toInt(),
      name: json['Name'] as String,
      suiteNo: json['SuiteNo'] as String,
      email: json['Email'] as String,
      phone: json['Phone'] as String,
      allocateDay: (json['AllocateDay'] as num).toInt(),
      allocateNight: (json['AllocateNight'] as num).toInt(),
      allocateAllDay: (json['AllocateAllDay'] as num).toInt(),
      takenDay: (json['TakenDay'] as num).toInt(),
      takenNight: (json['TakenNight'] as num).toInt(),
      takenAllDay: (json['TakenAllDay'] as num).toInt(),
      parkingMonth: (json['ParkingMonth'] as num).toInt(),
    );

Map<String, dynamic> _$$InfoDTOImplToJson(_$InfoDTOImpl instance) =>
    <String, dynamic>{
      'PinNo': instance.pinNo,
      'PinId': instance.pinId,
      'Name': instance.name,
      'SuiteNo': instance.suiteNo,
      'Email': instance.email,
      'Phone': instance.phone,
      'AllocateDay': instance.allocateDay,
      'AllocateNight': instance.allocateNight,
      'AllocateAllDay': instance.allocateAllDay,
      'TakenDay': instance.takenDay,
      'TakenNight': instance.takenNight,
      'TakenAllDay': instance.takenAllDay,
      'ParkingMonth': instance.parkingMonth,
    };
