import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/user_model.dart';

part 'user_dtos.freezed.dart';
part 'user_dtos.g.dart';

@freezed
class UserDTOs with _$UserDTOs {
  const UserDTOs._();

  const factory UserDTOs({
    required String Name,
    required String BuildingName,
    required String BuildingImage,
    required String CorporateNumber,
    required String Province,
    required String BuildingAddress,
    required String Token,
  }) = _UserDTOs;

  factory UserDTOs.fromJson(Map<String, dynamic> json) => _$UserDTOsFromJson(json);

  factory UserDTOs.fromDomain(User user) {
    return UserDTOs(
      Name: user.name,
      BuildingName: user.buildingName,
      BuildingImage: user.buildingImage,
      CorporateNumber: user.corporateNumber,
      Province: user.province,
      BuildingAddress: user.buildingAddress,
      Token: user.token,
    );
  }

  User toDomain() {
    return User(
      name: Name,
      buildingName: BuildingName,
      buildingImage: BuildingImage,
      corporateNumber: CorporateNumber,
      province: Province,
      buildingAddress: BuildingAddress,
      token: Token,
    );
  }
}