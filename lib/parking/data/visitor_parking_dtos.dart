import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sms_e_park/core/utils/date_time_util.dart';

import '../domain/visitor_parking_model.dart';

part 'visitor_parking_dtos.freezed.dart';
part 'visitor_parking_dtos.g.dart';


@freezed
class VisitorParkingDTO with _$VisitorParkingDTO {
  const VisitorParkingDTO._();
  const factory VisitorParkingDTO({
    @JsonKey(name: 'PinNo') required String pinNo,
    @JsonKey(name: 'PinId') required int pinId,
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'SuiteNo') required String suiteNo,
    @JsonKey(name: 'Email') required String email,
    @JsonKey(name: 'Phone') required String phone,
    @JsonKey(name: 'AllocateDay') required int allocateDay,
    @JsonKey(name: 'AllocateNight') required int allocateNight,
    @JsonKey(name: 'AllocateAllDay') required int allocateAllDay,
    @JsonKey(name: 'TakenDay') required int takenDay,
    @JsonKey(name: 'TakenNight') required int takenNight,
    @JsonKey(name: 'TakenAllDay') required int takenAllDay,
    @JsonKey(name: 'ParkingMonth') required int parkingMonth,
    @JsonKey(name: 'StartDate') required String startDate,
    @JsonKey(name: 'IsReadRules') required bool isReadRules,
    @JsonKey(name: 'ParkingFor') required String parkingFor,
    @JsonKey(name: 'StartTime') required String startTime,
    @JsonKey(name: 'EndTime') required String endTime,
    @JsonKey(name: 'EndDate') required String endDate,
    @JsonKey(name: 'NoQty') required int noQty,
    @JsonKey(name: 'PlateNo') required String plateNo,
    @JsonKey(name: 'ProvinceId') required int provinceId,
    @JsonKey(name: 'MakeId') required int makeId,
    @JsonKey(name: 'Model') required String model,
    @JsonKey(name: 'ApplyTime') required String applyTime,
  }) = _VisitorParkingDTO;

  factory VisitorParkingDTO.fromJson(Map<String, dynamic> json) => _$VisitorParkingDTOFromJson(json);

  factory VisitorParkingDTO.fromDomain(VisitorParking visitorParking) {
    return VisitorParkingDTO(
      pinNo: visitorParking.pinNo,
      pinId: visitorParking.pinId,
      name: visitorParking.name,
      suiteNo: visitorParking.suiteNo,
      email: visitorParking.email,
      phone: visitorParking.phone,
      allocateDay: visitorParking.allocateDay,
      allocateNight: visitorParking.allocateNight,
      allocateAllDay: visitorParking.allocateAllDay,
      takenDay: visitorParking.takenDay,
      takenNight: visitorParking.takenNight,
      takenAllDay: visitorParking.takenAllDay,
      parkingMonth: visitorParking.parkingMonth,
      startDate: visitorParking.startDate!.toSubmitText(),
      isReadRules: visitorParking.isReadRules,
      parkingFor: visitorParking.parkingFor,
      startTime: visitorParking.startTime,
      endTime: visitorParking.endTime,
      endDate: visitorParking.endDate!.toSubmitText(),
      noQty: visitorParking.noQty,
      plateNo: visitorParking.plateNo,
      provinceId: visitorParking.provinceId,
      makeId: visitorParking.makeId,
      model: visitorParking.model,
      applyTime: visitorParking.applyTime,
    );
  }

  VisitorParking toDomain() {
    return VisitorParking(
      pinNo: pinNo,
      pinId: pinId,
      name: name,
      suiteNo: suiteNo,
      email: email,
      phone: phone,
      allocateDay: allocateDay,
      allocateNight: allocateNight,
      allocateAllDay: allocateAllDay,
      takenDay: takenDay,
      takenNight: takenNight,
      takenAllDay: takenAllDay,
      parkingMonth: parkingMonth,
      startDate: startDate.toDateTime(),
      isReadRules: isReadRules,
      parkingFor: parkingFor,
      startTime: startTime,
      endTime: endTime,
      endDate: endDate.toDateTime(),
      noQty: noQty,
      plateNo: plateNo,
      provinceId: provinceId,
      makeId: makeId,
      model: model,
      applyTime: applyTime,
    );
  }
}
