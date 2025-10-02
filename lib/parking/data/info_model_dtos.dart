import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/info_model.dart';

part 'info_model_dtos.freezed.dart';
part 'info_model_dtos.g.dart';

@freezed
class InfoDTO with _$InfoDTO {
  const InfoDTO._();
  const factory InfoDTO({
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
  }) = _InfoDTO;

  factory InfoDTO.fromJson(Map<String, dynamic> json) => _$InfoDTOFromJson(json);

  factory InfoDTO.fromDomain(Info info) {
    return InfoDTO(
      pinNo: info.pinNo,
      pinId: info.pinId,
      name: info.name,
      suiteNo: info.suiteNo,
      email: info.email,
      phone: info.phone,
      allocateDay: info.allocateDay,
      allocateNight: info.allocateNight,
      allocateAllDay: info.allocateAllDay,
      takenDay: info.takenDay,
      takenNight: info.takenNight,
      takenAllDay: info.takenAllDay,
      parkingMonth: info.parkingMonth,
    );
  }

  Info toDomain() {
    return Info(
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
    );
  }
}
