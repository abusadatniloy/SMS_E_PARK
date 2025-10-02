import 'package:freezed_annotation/freezed_annotation.dart';

part 'visitor_parking_model.freezed.dart';

@freezed
class VisitorParking with _$VisitorParking {
  const factory VisitorParking({
    required String pinNo,
    required int pinId,
    required String name,
    required String suiteNo,
    required String email,
    required String phone,
    required int allocateDay,
    required int allocateNight,
    required int allocateAllDay,
    required int takenDay,
    required int takenNight,
    required int takenAllDay,
    required int parkingMonth,
    required DateTime? startDate,
    required bool isReadRules,
    required String parkingFor,
    required String startTime,
    required String endTime,
    required DateTime? endDate,
    required int noQty,
    required String plateNo,
    required int provinceId,
    required int makeId,
    required String model,
    required String applyTime,
  }) = _VisitorParking;

  factory VisitorParking.initial() => const VisitorParking(
      pinNo: '',
      pinId: -1,
      name: '',
      suiteNo: '',
      email: '',
      phone: '',
      allocateDay: -1,
      allocateNight: -1,
      allocateAllDay: -1,
      takenDay: -1,
      takenNight: -1,
      takenAllDay: -1,
      parkingMonth: -1,
      startDate: null,
      isReadRules: false,
      parkingFor: '',
      startTime: '',
      endTime: '',
      endDate: null,
      noQty: -1,
      plateNo: '',
      provinceId: -1,
      makeId: -1,
      model: '',
      applyTime: '');
}
