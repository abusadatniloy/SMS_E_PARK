// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserDTOs _$UserDTOsFromJson(Map<String, dynamic> json) {
  return _UserDTOs.fromJson(json);
}

/// @nodoc
mixin _$UserDTOs {
  String get Name => throw _privateConstructorUsedError;
  String get BuildingName => throw _privateConstructorUsedError;
  String get BuildingImage => throw _privateConstructorUsedError;
  String get CorporateNumber => throw _privateConstructorUsedError;
  String get Province => throw _privateConstructorUsedError;
  String get BuildingAddress => throw _privateConstructorUsedError;
  String get Token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserDTOsCopyWith<UserDTOs> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserDTOsCopyWith<$Res> {
  factory $UserDTOsCopyWith(UserDTOs value, $Res Function(UserDTOs) then) =
      _$UserDTOsCopyWithImpl<$Res, UserDTOs>;
  @useResult
  $Res call(
      {String Name,
      String BuildingName,
      String BuildingImage,
      String CorporateNumber,
      String Province,
      String BuildingAddress,
      String Token});
}

/// @nodoc
class _$UserDTOsCopyWithImpl<$Res, $Val extends UserDTOs>
    implements $UserDTOsCopyWith<$Res> {
  _$UserDTOsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Name = null,
    Object? BuildingName = null,
    Object? BuildingImage = null,
    Object? CorporateNumber = null,
    Object? Province = null,
    Object? BuildingAddress = null,
    Object? Token = null,
  }) {
    return _then(_value.copyWith(
      Name: null == Name
          ? _value.Name
          : Name // ignore: cast_nullable_to_non_nullable
              as String,
      BuildingName: null == BuildingName
          ? _value.BuildingName
          : BuildingName // ignore: cast_nullable_to_non_nullable
              as String,
      BuildingImage: null == BuildingImage
          ? _value.BuildingImage
          : BuildingImage // ignore: cast_nullable_to_non_nullable
              as String,
      CorporateNumber: null == CorporateNumber
          ? _value.CorporateNumber
          : CorporateNumber // ignore: cast_nullable_to_non_nullable
              as String,
      Province: null == Province
          ? _value.Province
          : Province // ignore: cast_nullable_to_non_nullable
              as String,
      BuildingAddress: null == BuildingAddress
          ? _value.BuildingAddress
          : BuildingAddress // ignore: cast_nullable_to_non_nullable
              as String,
      Token: null == Token
          ? _value.Token
          : Token // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserDTOsImplCopyWith<$Res>
    implements $UserDTOsCopyWith<$Res> {
  factory _$$UserDTOsImplCopyWith(
          _$UserDTOsImpl value, $Res Function(_$UserDTOsImpl) then) =
      __$$UserDTOsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String Name,
      String BuildingName,
      String BuildingImage,
      String CorporateNumber,
      String Province,
      String BuildingAddress,
      String Token});
}

/// @nodoc
class __$$UserDTOsImplCopyWithImpl<$Res>
    extends _$UserDTOsCopyWithImpl<$Res, _$UserDTOsImpl>
    implements _$$UserDTOsImplCopyWith<$Res> {
  __$$UserDTOsImplCopyWithImpl(
      _$UserDTOsImpl _value, $Res Function(_$UserDTOsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Name = null,
    Object? BuildingName = null,
    Object? BuildingImage = null,
    Object? CorporateNumber = null,
    Object? Province = null,
    Object? BuildingAddress = null,
    Object? Token = null,
  }) {
    return _then(_$UserDTOsImpl(
      Name: null == Name
          ? _value.Name
          : Name // ignore: cast_nullable_to_non_nullable
              as String,
      BuildingName: null == BuildingName
          ? _value.BuildingName
          : BuildingName // ignore: cast_nullable_to_non_nullable
              as String,
      BuildingImage: null == BuildingImage
          ? _value.BuildingImage
          : BuildingImage // ignore: cast_nullable_to_non_nullable
              as String,
      CorporateNumber: null == CorporateNumber
          ? _value.CorporateNumber
          : CorporateNumber // ignore: cast_nullable_to_non_nullable
              as String,
      Province: null == Province
          ? _value.Province
          : Province // ignore: cast_nullable_to_non_nullable
              as String,
      BuildingAddress: null == BuildingAddress
          ? _value.BuildingAddress
          : BuildingAddress // ignore: cast_nullable_to_non_nullable
              as String,
      Token: null == Token
          ? _value.Token
          : Token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserDTOsImpl extends _UserDTOs {
  const _$UserDTOsImpl(
      {required this.Name,
      required this.BuildingName,
      required this.BuildingImage,
      required this.CorporateNumber,
      required this.Province,
      required this.BuildingAddress,
      required this.Token})
      : super._();

  factory _$UserDTOsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserDTOsImplFromJson(json);

  @override
  final String Name;
  @override
  final String BuildingName;
  @override
  final String BuildingImage;
  @override
  final String CorporateNumber;
  @override
  final String Province;
  @override
  final String BuildingAddress;
  @override
  final String Token;

  @override
  String toString() {
    return 'UserDTOs(Name: $Name, BuildingName: $BuildingName, BuildingImage: $BuildingImage, CorporateNumber: $CorporateNumber, Province: $Province, BuildingAddress: $BuildingAddress, Token: $Token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDTOsImpl &&
            (identical(other.Name, Name) || other.Name == Name) &&
            (identical(other.BuildingName, BuildingName) ||
                other.BuildingName == BuildingName) &&
            (identical(other.BuildingImage, BuildingImage) ||
                other.BuildingImage == BuildingImage) &&
            (identical(other.CorporateNumber, CorporateNumber) ||
                other.CorporateNumber == CorporateNumber) &&
            (identical(other.Province, Province) ||
                other.Province == Province) &&
            (identical(other.BuildingAddress, BuildingAddress) ||
                other.BuildingAddress == BuildingAddress) &&
            (identical(other.Token, Token) || other.Token == Token));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, Name, BuildingName,
      BuildingImage, CorporateNumber, Province, BuildingAddress, Token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDTOsImplCopyWith<_$UserDTOsImpl> get copyWith =>
      __$$UserDTOsImplCopyWithImpl<_$UserDTOsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserDTOsImplToJson(
      this,
    );
  }
}

abstract class _UserDTOs extends UserDTOs {
  const factory _UserDTOs(
      {required final String Name,
      required final String BuildingName,
      required final String BuildingImage,
      required final String CorporateNumber,
      required final String Province,
      required final String BuildingAddress,
      required final String Token}) = _$UserDTOsImpl;
  const _UserDTOs._() : super._();

  factory _UserDTOs.fromJson(Map<String, dynamic> json) =
      _$UserDTOsImpl.fromJson;

  @override
  String get Name;
  @override
  String get BuildingName;
  @override
  String get BuildingImage;
  @override
  String get CorporateNumber;
  @override
  String get Province;
  @override
  String get BuildingAddress;
  @override
  String get Token;
  @override
  @JsonKey(ignore: true)
  _$$UserDTOsImplCopyWith<_$UserDTOsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
