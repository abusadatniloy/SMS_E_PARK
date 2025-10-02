import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';


@freezed
class User with _$User {
  @HiveType(typeId: 0)
  const factory User({
    @HiveField(0) required String name,
    @HiveField(1) required String buildingName,
    @HiveField(2) required String buildingImage,
    @HiveField(3) required String corporateNumber,
    @HiveField(4) required String province,
    @HiveField(5) required String buildingAddress,
    @HiveField(6) required String token,
  }) = _User;

}