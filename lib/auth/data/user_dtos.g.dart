// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserDTOsImpl _$$UserDTOsImplFromJson(Map<String, dynamic> json) =>
    _$UserDTOsImpl(
      Name: json['Name'] as String,
      BuildingName: json['BuildingName'] as String,
      BuildingImage: json['BuildingImage'] as String,
      CorporateNumber: json['CorporateNumber'] as String,
      Province: json['Province'] as String,
      BuildingAddress: json['BuildingAddress'] as String,
      Token: json['Token'] as String,
    );

Map<String, dynamic> _$$UserDTOsImplToJson(_$UserDTOsImpl instance) =>
    <String, dynamic>{
      'Name': instance.Name,
      'BuildingName': instance.BuildingName,
      'BuildingImage': instance.BuildingImage,
      'CorporateNumber': instance.CorporateNumber,
      'Province': instance.Province,
      'BuildingAddress': instance.BuildingAddress,
      'Token': instance.Token,
    };
