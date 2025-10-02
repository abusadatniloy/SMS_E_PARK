// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parking_for_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkingForDTOImpl _$$ParkingForDTOImplFromJson(Map<String, dynamic> json) =>
    _$ParkingForDTOImpl(
      id: (json['Id'] as num).toInt(),
      name: json['Name'] as String,
      startTime: json['StartTime'] as String,
      endTime: json['EndTime'] as String,
    );

Map<String, dynamic> _$$ParkingForDTOImplToJson(_$ParkingForDTOImpl instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'StartTime': instance.startTime,
      'EndTime': instance.endTime,
    };
