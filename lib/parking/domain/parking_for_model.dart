import 'package:freezed_annotation/freezed_annotation.dart';

part 'parking_for_model.freezed.dart';


@freezed
class ParkingFor with _$ParkingFor {
  const factory ParkingFor({
    required int id,
    required String name,
    required String startTime,
    required String endTime,
  }) = _ParkingFor;

}
