// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visitor_parking_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VisitorParkingDTOImpl _$$VisitorParkingDTOImplFromJson(
        Map<String, dynamic> json) =>
    _$VisitorParkingDTOImpl(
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
      startDate: json['StartDate'] as String,
      isReadRules: json['IsReadRules'] as bool,
      parkingFor: json['ParkingFor'] as String,
      startTime: json['StartTime'] as String,
      endTime: json['EndTime'] as String,
      endDate: json['EndDate'] as String,
      noQty: (json['NoQty'] as num).toInt(),
      plateNo: json['PlateNo'] as String,
      provinceId: (json['ProvinceId'] as num).toInt(),
      makeId: (json['MakeId'] as num).toInt(),
      model: json['Model'] as String,
      applyTime: json['ApplyTime'] as String,
    );

Map<String, dynamic> _$$VisitorParkingDTOImplToJson(
        _$VisitorParkingDTOImpl instance) =>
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
      'StartDate': instance.startDate,
      'IsReadRules': instance.isReadRules,
      'ParkingFor': instance.parkingFor,
      'StartTime': instance.startTime,
      'EndTime': instance.endTime,
      'EndDate': instance.endDate,
      'NoQty': instance.noQty,
      'PlateNo': instance.plateNo,
      'ProvinceId': instance.provinceId,
      'MakeId': instance.makeId,
      'Model': instance.model,
      'ApplyTime': instance.applyTime,
    };
