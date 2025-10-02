// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserAccountDTO _$UserAccountDTOFromJson(Map<String, dynamic> json) {
  return _UserAccountDTO.fromJson(json);
}

/// @nodoc
mixin _$UserAccountDTO {
  @JsonKey(name: 'Name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'ApartmentNo')
  String get apartmentNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'Email')
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'Phone')
  String get phone => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserAccountDTOCopyWith<UserAccountDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAccountDTOCopyWith<$Res> {
  factory $UserAccountDTOCopyWith(
          UserAccountDTO value, $Res Function(UserAccountDTO) then) =
      _$UserAccountDTOCopyWithImpl<$Res, UserAccountDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'Name') String name,
      @JsonKey(name: 'ApartmentNo') String apartmentNo,
      @JsonKey(name: 'Email') String email,
      @JsonKey(name: 'Phone') String phone});
}

/// @nodoc
class _$UserAccountDTOCopyWithImpl<$Res, $Val extends UserAccountDTO>
    implements $UserAccountDTOCopyWith<$Res> {
  _$UserAccountDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? apartmentNo = null,
    Object? email = null,
    Object? phone = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      apartmentNo: null == apartmentNo
          ? _value.apartmentNo
          : apartmentNo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserAccountDTOImplCopyWith<$Res>
    implements $UserAccountDTOCopyWith<$Res> {
  factory _$$UserAccountDTOImplCopyWith(_$UserAccountDTOImpl value,
          $Res Function(_$UserAccountDTOImpl) then) =
      __$$UserAccountDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'Name') String name,
      @JsonKey(name: 'ApartmentNo') String apartmentNo,
      @JsonKey(name: 'Email') String email,
      @JsonKey(name: 'Phone') String phone});
}

/// @nodoc
class __$$UserAccountDTOImplCopyWithImpl<$Res>
    extends _$UserAccountDTOCopyWithImpl<$Res, _$UserAccountDTOImpl>
    implements _$$UserAccountDTOImplCopyWith<$Res> {
  __$$UserAccountDTOImplCopyWithImpl(
      _$UserAccountDTOImpl _value, $Res Function(_$UserAccountDTOImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? apartmentNo = null,
    Object? email = null,
    Object? phone = null,
  }) {
    return _then(_$UserAccountDTOImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      apartmentNo: null == apartmentNo
          ? _value.apartmentNo
          : apartmentNo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAccountDTOImpl extends _UserAccountDTO {
  const _$UserAccountDTOImpl(
      {@JsonKey(name: 'Name') required this.name,
      @JsonKey(name: 'ApartmentNo') required this.apartmentNo,
      @JsonKey(name: 'Email') required this.email,
      @JsonKey(name: 'Phone') required this.phone})
      : super._();

  factory _$UserAccountDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAccountDTOImplFromJson(json);

  @override
  @JsonKey(name: 'Name')
  final String name;
  @override
  @JsonKey(name: 'ApartmentNo')
  final String apartmentNo;
  @override
  @JsonKey(name: 'Email')
  final String email;
  @override
  @JsonKey(name: 'Phone')
  final String phone;

  @override
  String toString() {
    return 'UserAccountDTO(name: $name, apartmentNo: $apartmentNo, email: $email, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAccountDTOImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.apartmentNo, apartmentNo) ||
                other.apartmentNo == apartmentNo) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, apartmentNo, email, phone);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAccountDTOImplCopyWith<_$UserAccountDTOImpl> get copyWith =>
      __$$UserAccountDTOImplCopyWithImpl<_$UserAccountDTOImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAccountDTOImplToJson(
      this,
    );
  }
}

abstract class _UserAccountDTO extends UserAccountDTO {
  const factory _UserAccountDTO(
          {@JsonKey(name: 'Name') required final String name,
          @JsonKey(name: 'ApartmentNo') required final String apartmentNo,
          @JsonKey(name: 'Email') required final String email,
          @JsonKey(name: 'Phone') required final String phone}) =
      _$UserAccountDTOImpl;
  const _UserAccountDTO._() : super._();

  factory _UserAccountDTO.fromJson(Map<String, dynamic> json) =
      _$UserAccountDTOImpl.fromJson;

  @override
  @JsonKey(name: 'Name')
  String get name;
  @override
  @JsonKey(name: 'ApartmentNo')
  String get apartmentNo;
  @override
  @JsonKey(name: 'Email')
  String get email;
  @override
  @JsonKey(name: 'Phone')
  String get phone;
  @override
  @JsonKey(ignore: true)
  _$$UserAccountDTOImplCopyWith<_$UserAccountDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
