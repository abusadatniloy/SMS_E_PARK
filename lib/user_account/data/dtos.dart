import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sms_e_park/user_account/domain/models.dart';

part 'dtos.freezed.dart';

part 'dtos.g.dart';

@freezed
class UserAccountDTO with _$UserAccountDTO {
  const UserAccountDTO._();
  const factory UserAccountDTO({
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'ApartmentNo') required String apartmentNo,
    @JsonKey(name: 'Email') required String email,
    @JsonKey(name: 'Phone') required String phone,
  }) = _UserAccountDTO;

  factory UserAccountDTO.fromJson(Map<String, dynamic> json) =>
      _$UserAccountDTOFromJson(json);

  factory UserAccountDTO.fromDomain(UserAccount model) => UserAccountDTO(
      name: model.name,
      apartmentNo: model.apartmentNo,
      email: model.email,
      phone: model.phone);

  UserAccount toDomain() => UserAccount(
      name: name, apartmentNo: apartmentNo, email: email, phone: phone);
}
