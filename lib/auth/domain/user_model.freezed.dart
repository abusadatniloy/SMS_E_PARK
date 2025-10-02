// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$User {
  @HiveField(0)
  String get name => throw _privateConstructorUsedError;
  @HiveField(1)
  String get buildingName => throw _privateConstructorUsedError;
  @HiveField(2)
  String get buildingImage => throw _privateConstructorUsedError;
  @HiveField(3)
  String get corporateNumber => throw _privateConstructorUsedError;
  @HiveField(4)
  String get province => throw _privateConstructorUsedError;
  @HiveField(5)
  String get buildingAddress => throw _privateConstructorUsedError;
  @HiveField(6)
  String get token => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) String buildingName,
      @HiveField(2) String buildingImage,
      @HiveField(3) String corporateNumber,
      @HiveField(4) String province,
      @HiveField(5) String buildingAddress,
      @HiveField(6) String token});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? buildingName = null,
    Object? buildingImage = null,
    Object? corporateNumber = null,
    Object? province = null,
    Object? buildingAddress = null,
    Object? token = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      buildingName: null == buildingName
          ? _value.buildingName
          : buildingName // ignore: cast_nullable_to_non_nullable
              as String,
      buildingImage: null == buildingImage
          ? _value.buildingImage
          : buildingImage // ignore: cast_nullable_to_non_nullable
              as String,
      corporateNumber: null == corporateNumber
          ? _value.corporateNumber
          : corporateNumber // ignore: cast_nullable_to_non_nullable
              as String,
      province: null == province
          ? _value.province
          : province // ignore: cast_nullable_to_non_nullable
              as String,
      buildingAddress: null == buildingAddress
          ? _value.buildingAddress
          : buildingAddress // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) String buildingName,
      @HiveField(2) String buildingImage,
      @HiveField(3) String corporateNumber,
      @HiveField(4) String province,
      @HiveField(5) String buildingAddress,
      @HiveField(6) String token});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? buildingName = null,
    Object? buildingImage = null,
    Object? corporateNumber = null,
    Object? province = null,
    Object? buildingAddress = null,
    Object? token = null,
  }) {
    return _then(_$UserImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      buildingName: null == buildingName
          ? _value.buildingName
          : buildingName // ignore: cast_nullable_to_non_nullable
              as String,
      buildingImage: null == buildingImage
          ? _value.buildingImage
          : buildingImage // ignore: cast_nullable_to_non_nullable
              as String,
      corporateNumber: null == corporateNumber
          ? _value.corporateNumber
          : corporateNumber // ignore: cast_nullable_to_non_nullable
              as String,
      province: null == province
          ? _value.province
          : province // ignore: cast_nullable_to_non_nullable
              as String,
      buildingAddress: null == buildingAddress
          ? _value.buildingAddress
          : buildingAddress // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@HiveType(typeId: 0)
class _$UserImpl implements _User {
  const _$UserImpl(
      {@HiveField(0) required this.name,
      @HiveField(1) required this.buildingName,
      @HiveField(2) required this.buildingImage,
      @HiveField(3) required this.corporateNumber,
      @HiveField(4) required this.province,
      @HiveField(5) required this.buildingAddress,
      @HiveField(6) required this.token});

  @override
  @HiveField(0)
  final String name;
  @override
  @HiveField(1)
  final String buildingName;
  @override
  @HiveField(2)
  final String buildingImage;
  @override
  @HiveField(3)
  final String corporateNumber;
  @override
  @HiveField(4)
  final String province;
  @override
  @HiveField(5)
  final String buildingAddress;
  @override
  @HiveField(6)
  final String token;

  @override
  String toString() {
    return 'User(name: $name, buildingName: $buildingName, buildingImage: $buildingImage, corporateNumber: $corporateNumber, province: $province, buildingAddress: $buildingAddress, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.buildingName, buildingName) ||
                other.buildingName == buildingName) &&
            (identical(other.buildingImage, buildingImage) ||
                other.buildingImage == buildingImage) &&
            (identical(other.corporateNumber, corporateNumber) ||
                other.corporateNumber == corporateNumber) &&
            (identical(other.province, province) ||
                other.province == province) &&
            (identical(other.buildingAddress, buildingAddress) ||
                other.buildingAddress == buildingAddress) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, buildingName,
      buildingImage, corporateNumber, province, buildingAddress, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);
}

abstract class _User implements User {
  const factory _User(
      {@HiveField(0) required final String name,
      @HiveField(1) required final String buildingName,
      @HiveField(2) required final String buildingImage,
      @HiveField(3) required final String corporateNumber,
      @HiveField(4) required final String province,
      @HiveField(5) required final String buildingAddress,
      @HiveField(6) required final String token}) = _$UserImpl;

  @override
  @HiveField(0)
  String get name;
  @override
  @HiveField(1)
  String get buildingName;
  @override
  @HiveField(2)
  String get buildingImage;
  @override
  @HiveField(3)
  String get corporateNumber;
  @override
  @HiveField(4)
  String get province;
  @override
  @HiveField(5)
  String get buildingAddress;
  @override
  @HiveField(6)
  String get token;
  @override
  @JsonKey(ignore: true)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
