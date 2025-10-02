// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAccountDTOImpl _$$UserAccountDTOImplFromJson(Map<String, dynamic> json) =>
    _$UserAccountDTOImpl(
      name: json['Name'] as String,
      apartmentNo: json['ApartmentNo'] as String,
      email: json['Email'] as String,
      phone: json['Phone'] as String,
    );

Map<String, dynamic> _$$UserAccountDTOImplToJson(
        _$UserAccountDTOImpl instance) =>
    <String, dynamic>{
      'Name': instance.name,
      'ApartmentNo': instance.apartmentNo,
      'Email': instance.email,
      'Phone': instance.phone,
    };
