import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/visitor_parking_report_model.dart';

part 'visitor_parking_report_dtos.freezed.dart';
part 'visitor_parking_report_dtos.g.dart';

@freezed
class VisitorParkingReportDTO with _$VisitorParkingReportDTO {
  const VisitorParkingReportDTO._();
  const factory VisitorParkingReportDTO({
    @JsonKey(name: 'PlateNo') required String plateNo,
    @JsonKey(name: 'Province') required String province,
    @JsonKey(name: 'ApartmentNo') required String apartmentNo,
    @JsonKey(name: 'Make') required String make,
    @JsonKey(name: 'Model') required String model,
    @JsonKey(name: 'StartDate') required String startDate,
    @JsonKey(name: 'EndDate') required String endDate,
    @JsonKey(name: 'TDay') required int tDay,
    @JsonKey(name: 'TNight') required int tNight,
    @JsonKey(name: 'T24Hours') required int t24Hours,
    @JsonKey(name: 'Email') required String email,
    @JsonKey(name: 'Phone') required String phone,
    @JsonKey(name: 'TotalCount') required int totalCount,
  }) = _VisitorParkingReportDTO;

  factory VisitorParkingReportDTO.fromJson(Map<String, dynamic> json) => _$VisitorParkingReportDTOFromJson(json);

  factory VisitorParkingReportDTO.fromDomain(VisitorParkingReportModel visitorParkingReportModel) {
    return VisitorParkingReportDTO(
      plateNo: visitorParkingReportModel.plateNo,
      province: visitorParkingReportModel.province,
      apartmentNo: visitorParkingReportModel.apartmentNo,
      make: visitorParkingReportModel.make,
      model: visitorParkingReportModel.model,
      startDate: visitorParkingReportModel.startDate,
      endDate: visitorParkingReportModel.endDate,
      tDay: visitorParkingReportModel.tDay,
      tNight: visitorParkingReportModel.tNight,
      t24Hours: visitorParkingReportModel.t24Hours,
      email: visitorParkingReportModel.email,
      phone: visitorParkingReportModel.phone,
      totalCount: visitorParkingReportModel.totalCount,
    );
  }

  VisitorParkingReportModel toDomain() {
    return VisitorParkingReportModel(
      plateNo: plateNo,
      province: province,
      apartmentNo: apartmentNo,
      make: make,
      model: model,
      startDate: startDate,
      endDate: endDate,
      tDay: tDay,
      tNight: tNight,
      t24Hours: t24Hours,
      email: email,
      phone: phone,
      totalCount: totalCount,
    );
  }
}
