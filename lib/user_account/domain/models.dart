import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';

@freezed
class UserAccount with _$UserAccount {
  const factory UserAccount({
    required String name,
    required String apartmentNo,
    required String email,
    required String phone
}) = _UserAccount;

  factory UserAccount.initial() => const UserAccount(name: '', apartmentNo: '', email: '', phone: '');

}
