import 'package:freezed_annotation/freezed_annotation.dart';

part 'visitor_parking_report_model.freezed.dart';

@freezed
class VisitorParkingReportModel with _$VisitorParkingReportModel {
  const factory VisitorParkingReportModel({
    required String plateNo,
    required String province,
    required String apartmentNo,
    required String make,
    required String model,
    required String startDate,
    required String endDate,
    required int tDay,
    required int tNight,
    required int t24Hours,
    required String email,
    required String phone,
    required int totalCount,
  }) = _VisitorParkingReportModel;

}
