import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/parking_for_model.dart';

part 'parking_for_dtos.freezed.dart';
part 'parking_for_dtos.g.dart';

@freezed
class ParkingForDTO with _$ParkingForDTO {
  const ParkingForDTO._();
  const factory ParkingForDTO({
    @JsonKey(name: 'Id') required int id,
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'StartTime') required String startTime,
    @JsonKey(name: 'EndTime') required String endTime,
  }) = _ParkingForDTO;

  factory ParkingForDTO.fromJson(Map<String, dynamic> json) => _$ParkingForDTOFromJson(json);

  factory ParkingForDTO.fromDomain(ParkingFor parkingFor) {
    return ParkingForDTO(
      id: parkingFor.id,
      name: parkingFor.name,
      startTime: parkingFor.startTime,
      endTime: parkingFor.endTime,
    );
  }

  ParkingFor toDomain() {
    return ParkingFor(
      id: id,
      name: name,
      startTime: startTime,
      endTime: endTime,
    );
  }
}
