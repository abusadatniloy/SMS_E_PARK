import 'package:freezed_annotation/freezed_annotation.dart';

part 'info_model.freezed.dart';

@freezed
class Info with _$Info {
  const factory Info({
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
  }) = _Info;

}
