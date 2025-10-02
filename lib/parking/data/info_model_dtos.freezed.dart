// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'info_model_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InfoDTO _$InfoDTOFromJson(Map<String, dynamic> json) {
  return _InfoDTO.fromJson(json);
}

/// @nodoc
mixin _$InfoDTO {
  @JsonKey(name: 'PinNo')
  String get pinNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'PinId')
  int get pinId => throw _privateConstructorUsedError;
  @JsonKey(name: 'Name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'SuiteNo')
  String get suiteNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'Email')
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'Phone')
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'AllocateDay')
  int get allocateDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'AllocateNight')
  int get allocateNight => throw _privateConstructorUsedError;
  @JsonKey(name: 'AllocateAllDay')
  int get allocateAllDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'TakenDay')
  int get takenDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'TakenNight')
  int get takenNight => throw _privateConstructorUsedError;
  @JsonKey(name: 'TakenAllDay')
  int get takenAllDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'ParkingMonth')
  int get parkingMonth => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InfoDTOCopyWith<InfoDTO> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfoDTOCopyWith<$Res> {
  factory $InfoDTOCopyWith(InfoDTO value, $Res Function(InfoDTO) then) =
      _$InfoDTOCopyWithImpl<$Res, InfoDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'PinNo') String pinNo,
      @JsonKey(name: 'PinId') int pinId,
      @JsonKey(name: 'Name') String name,
      @JsonKey(name: 'SuiteNo') String suiteNo,
      @JsonKey(name: 'Email') String email,
      @JsonKey(name: 'Phone') String phone,
      @JsonKey(name: 'AllocateDay') int allocateDay,
      @JsonKey(name: 'AllocateNight') int allocateNight,
      @JsonKey(name: 'AllocateAllDay') int allocateAllDay,
      @JsonKey(name: 'TakenDay') int takenDay,
      @JsonKey(name: 'TakenNight') int takenNight,
      @JsonKey(name: 'TakenAllDay') int takenAllDay,
      @JsonKey(name: 'ParkingMonth') int parkingMonth});
}

/// @nodoc
class _$InfoDTOCopyWithImpl<$Res, $Val extends InfoDTO>
    implements $InfoDTOCopyWith<$Res> {
  _$InfoDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pinNo = null,
    Object? pinId = null,
    Object? name = null,
    Object? suiteNo = null,
    Object? email = null,
    Object? phone = null,
    Object? allocateDay = null,
    Object? allocateNight = null,
    Object? allocateAllDay = null,
    Object? takenDay = null,
    Object? takenNight = null,
    Object? takenAllDay = null,
    Object? parkingMonth = null,
  }) {
    return _then(_value.copyWith(
      pinNo: null == pinNo
          ? _value.pinNo
          : pinNo // ignore: cast_nullable_to_non_nullable
              as String,
      pinId: null == pinId
          ? _value.pinId
          : pinId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      suiteNo: null == suiteNo
          ? _value.suiteNo
          : suiteNo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      allocateDay: null == allocateDay
          ? _value.allocateDay
          : allocateDay // ignore: cast_nullable_to_non_nullable
              as int,
      allocateNight: null == allocateNight
          ? _value.allocateNight
          : allocateNight // ignore: cast_nullable_to_non_nullable
              as int,
      allocateAllDay: null == allocateAllDay
          ? _value.allocateAllDay
          : allocateAllDay // ignore: cast_nullable_to_non_nullable
              as int,
      takenDay: null == takenDay
          ? _value.takenDay
          : takenDay // ignore: cast_nullable_to_non_nullable
              as int,
      takenNight: null == takenNight
          ? _value.takenNight
          : takenNight // ignore: cast_nullable_to_non_nullable
              as int,
      takenAllDay: null == takenAllDay
          ? _value.takenAllDay
          : takenAllDay // ignore: cast_nullable_to_non_nullable
              as int,
      parkingMonth: null == parkingMonth
          ? _value.parkingMonth
          : parkingMonth // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfoDTOImplCopyWith<$Res> implements $InfoDTOCopyWith<$Res> {
  factory _$$InfoDTOImplCopyWith(
          _$InfoDTOImpl value, $Res Function(_$InfoDTOImpl) then) =
      __$$InfoDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'PinNo') String pinNo,
      @JsonKey(name: 'PinId') int pinId,
      @JsonKey(name: 'Name') String name,
      @JsonKey(name: 'SuiteNo') String suiteNo,
      @JsonKey(name: 'Email') String email,
      @JsonKey(name: 'Phone') String phone,
      @JsonKey(name: 'AllocateDay') int allocateDay,
      @JsonKey(name: 'AllocateNight') int allocateNight,
      @JsonKey(name: 'AllocateAllDay') int allocateAllDay,
      @JsonKey(name: 'TakenDay') int takenDay,
      @JsonKey(name: 'TakenNight') int takenNight,
      @JsonKey(name: 'TakenAllDay') int takenAllDay,
      @JsonKey(name: 'ParkingMonth') int parkingMonth});
}

/// @nodoc
class __$$InfoDTOImplCopyWithImpl<$Res>
    extends _$InfoDTOCopyWithImpl<$Res, _$InfoDTOImpl>
    implements _$$InfoDTOImplCopyWith<$Res> {
  __$$InfoDTOImplCopyWithImpl(
      _$InfoDTOImpl _value, $Res Function(_$InfoDTOImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pinNo = null,
    Object? pinId = null,
    Object? name = null,
    Object? suiteNo = null,
    Object? email = null,
    Object? phone = null,
    Object? allocateDay = null,
    Object? allocateNight = null,
    Object? allocateAllDay = null,
    Object? takenDay = null,
    Object? takenNight = null,
    Object? takenAllDay = null,
    Object? parkingMonth = null,
  }) {
    return _then(_$InfoDTOImpl(
      pinNo: null == pinNo
          ? _value.pinNo
          : pinNo // ignore: cast_nullable_to_non_nullable
              as String,
      pinId: null == pinId
          ? _value.pinId
          : pinId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      suiteNo: null == suiteNo
          ? _value.suiteNo
          : suiteNo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      allocateDay: null == allocateDay
          ? _value.allocateDay
          : allocateDay // ignore: cast_nullable_to_non_nullable
              as int,
      allocateNight: null == allocateNight
          ? _value.allocateNight
          : allocateNight // ignore: cast_nullable_to_non_nullable
              as int,
      allocateAllDay: null == allocateAllDay
          ? _value.allocateAllDay
          : allocateAllDay // ignore: cast_nullable_to_non_nullable
              as int,
      takenDay: null == takenDay
          ? _value.takenDay
          : takenDay // ignore: cast_nullable_to_non_nullable
              as int,
      takenNight: null == takenNight
          ? _value.takenNight
          : takenNight // ignore: cast_nullable_to_non_nullable
              as int,
      takenAllDay: null == takenAllDay
          ? _value.takenAllDay
          : takenAllDay // ignore: cast_nullable_to_non_nullable
              as int,
      parkingMonth: null == parkingMonth
          ? _value.parkingMonth
          : parkingMonth // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfoDTOImpl extends _InfoDTO {
  const _$InfoDTOImpl(
      {@JsonKey(name: 'PinNo') required this.pinNo,
      @JsonKey(name: 'PinId') required this.pinId,
      @JsonKey(name: 'Name') required this.name,
      @JsonKey(name: 'SuiteNo') required this.suiteNo,
      @JsonKey(name: 'Email') required this.email,
      @JsonKey(name: 'Phone') required this.phone,
      @JsonKey(name: 'AllocateDay') required this.allocateDay,
      @JsonKey(name: 'AllocateNight') required this.allocateNight,
      @JsonKey(name: 'AllocateAllDay') required this.allocateAllDay,
      @JsonKey(name: 'TakenDay') required this.takenDay,
      @JsonKey(name: 'TakenNight') required this.takenNight,
      @JsonKey(name: 'TakenAllDay') required this.takenAllDay,
      @JsonKey(name: 'ParkingMonth') required this.parkingMonth})
      : super._();

  factory _$InfoDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfoDTOImplFromJson(json);

  @override
  @JsonKey(name: 'PinNo')
  final String pinNo;
  @override
  @JsonKey(name: 'PinId')
  final int pinId;
  @override
  @JsonKey(name: 'Name')
  final String name;
  @override
  @JsonKey(name: 'SuiteNo')
  final String suiteNo;
  @override
  @JsonKey(name: 'Email')
  final String email;
  @override
  @JsonKey(name: 'Phone')
  final String phone;
  @override
  @JsonKey(name: 'AllocateDay')
  final int allocateDay;
  @override
  @JsonKey(name: 'AllocateNight')
  final int allocateNight;
  @override
  @JsonKey(name: 'AllocateAllDay')
  final int allocateAllDay;
  @override
  @JsonKey(name: 'TakenDay')
  final int takenDay;
  @override
  @JsonKey(name: 'TakenNight')
  final int takenNight;
  @override
  @JsonKey(name: 'TakenAllDay')
  final int takenAllDay;
  @override
  @JsonKey(name: 'ParkingMonth')
  final int parkingMonth;

  @override
  String toString() {
    return 'InfoDTO(pinNo: $pinNo, pinId: $pinId, name: $name, suiteNo: $suiteNo, email: $email, phone: $phone, allocateDay: $allocateDay, allocateNight: $allocateNight, allocateAllDay: $allocateAllDay, takenDay: $takenDay, takenNight: $takenNight, takenAllDay: $takenAllDay, parkingMonth: $parkingMonth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfoDTOImpl &&
            (identical(other.pinNo, pinNo) || other.pinNo == pinNo) &&
            (identical(other.pinId, pinId) || other.pinId == pinId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.suiteNo, suiteNo) || other.suiteNo == suiteNo) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.allocateDay, allocateDay) ||
                other.allocateDay == allocateDay) &&
            (identical(other.allocateNight, allocateNight) ||
                other.allocateNight == allocateNight) &&
            (identical(other.allocateAllDay, allocateAllDay) ||
                other.allocateAllDay == allocateAllDay) &&
            (identical(other.takenDay, takenDay) ||
                other.takenDay == takenDay) &&
            (identical(other.takenNight, takenNight) ||
                other.takenNight == takenNight) &&
            (identical(other.takenAllDay, takenAllDay) ||
                other.takenAllDay == takenAllDay) &&
            (identical(other.parkingMonth, parkingMonth) ||
                other.parkingMonth == parkingMonth));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pinNo,
      pinId,
      name,
      suiteNo,
      email,
      phone,
      allocateDay,
      allocateNight,
      allocateAllDay,
      takenDay,
      takenNight,
      takenAllDay,
      parkingMonth);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InfoDTOImplCopyWith<_$InfoDTOImpl> get copyWith =>
      __$$InfoDTOImplCopyWithImpl<_$InfoDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfoDTOImplToJson(
      this,
    );
  }
}

abstract class _InfoDTO extends InfoDTO {
  const factory _InfoDTO(
          {@JsonKey(name: 'PinNo') required final String pinNo,
          @JsonKey(name: 'PinId') required final int pinId,
          @JsonKey(name: 'Name') required final String name,
          @JsonKey(name: 'SuiteNo') required final String suiteNo,
          @JsonKey(name: 'Email') required final String email,
          @JsonKey(name: 'Phone') required final String phone,
          @JsonKey(name: 'AllocateDay') required final int allocateDay,
          @JsonKey(name: 'AllocateNight') required final int allocateNight,
          @JsonKey(name: 'AllocateAllDay') required final int allocateAllDay,
          @JsonKey(name: 'TakenDay') required final int takenDay,
          @JsonKey(name: 'TakenNight') required final int takenNight,
          @JsonKey(name: 'TakenAllDay') required final int takenAllDay,
          @JsonKey(name: 'ParkingMonth') required final int parkingMonth}) =
      _$InfoDTOImpl;
  const _InfoDTO._() : super._();

  factory _InfoDTO.fromJson(Map<String, dynamic> json) = _$InfoDTOImpl.fromJson;

  @override
  @JsonKey(name: 'PinNo')
  String get pinNo;
  @override
  @JsonKey(name: 'PinId')
  int get pinId;
  @override
  @JsonKey(name: 'Name')
  String get name;
  @override
  @JsonKey(name: 'SuiteNo')
  String get suiteNo;
  @override
  @JsonKey(name: 'Email')
  String get email;
  @override
  @JsonKey(name: 'Phone')
  String get phone;
  @override
  @JsonKey(name: 'AllocateDay')
  int get allocateDay;
  @override
  @JsonKey(name: 'AllocateNight')
  int get allocateNight;
  @override
  @JsonKey(name: 'AllocateAllDay')
  int get allocateAllDay;
  @override
  @JsonKey(name: 'TakenDay')
  int get takenDay;
  @override
  @JsonKey(name: 'TakenNight')
  int get takenNight;
  @override
  @JsonKey(name: 'TakenAllDay')
  int get takenAllDay;
  @override
  @JsonKey(name: 'ParkingMonth')
  int get parkingMonth;
  @override
  @JsonKey(ignore: true)
  _$$InfoDTOImplCopyWith<_$InfoDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
