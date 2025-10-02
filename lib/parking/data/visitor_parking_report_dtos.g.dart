// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visitor_parking_report_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VisitorParkingReportDTOImpl _$$VisitorParkingReportDTOImplFromJson(
        Map<String, dynamic> json) =>
    _$VisitorParkingReportDTOImpl(
      plateNo: json['PlateNo'] as String,
      province: json['Province'] as String,
      apartmentNo: json['ApartmentNo'] as String,
      make: json['Make'] as String,
      model: json['Model'] as String,
      startDate: json['StartDate'] as String,
      endDate: json['EndDate'] as String,
      tDay: (json['TDay'] as num).toInt(),
      tNight: (json['TNight'] as num).toInt(),
      t24Hours: (json['T24Hours'] as num).toInt(),
      email: json['Email'] as String,
      phone: json['Phone'] as String,
      totalCount: (json['TotalCount'] as num).toInt(),
    );

Map<String, dynamic> _$$VisitorParkingReportDTOImplToJson(
        _$VisitorParkingReportDTOImpl instance) =>
    <String, dynamic>{
      'PlateNo': instance.plateNo,
      'Province': instance.province,
      'ApartmentNo': instance.apartmentNo,
      'Make': instance.make,
      'Model': instance.model,
      'StartDate': instance.startDate,
      'EndDate': instance.endDate,
      'TDay': instance.tDay,
      'TNight': instance.tNight,
      'T24Hours': instance.t24Hours,
      'Email': instance.email,
      'Phone': instance.phone,
      'TotalCount': instance.totalCount,
    };
