// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parking_for_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ParkingForDTO _$ParkingForDTOFromJson(Map<String, dynamic> json) {
  return _ParkingForDTO.fromJson(json);
}

/// @nodoc
mixin _$ParkingForDTO {
  @JsonKey(name: 'Id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'Name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'StartTime')
  String get startTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'EndTime')
  String get endTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ParkingForDTOCopyWith<ParkingForDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkingForDTOCopyWith<$Res> {
  factory $ParkingForDTOCopyWith(
          ParkingForDTO value, $Res Function(ParkingForDTO) then) =
      _$ParkingForDTOCopyWithImpl<$Res, ParkingForDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'Id') int id,
      @JsonKey(name: 'Name') String name,
      @JsonKey(name: 'StartTime') String startTime,
      @JsonKey(name: 'EndTime') String endTime});
}

/// @nodoc
class _$ParkingForDTOCopyWithImpl<$Res, $Val extends ParkingForDTO>
    implements $ParkingForDTOCopyWith<$Res> {
  _$ParkingForDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? startTime = null,
    Object? endTime = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParkingForDTOImplCopyWith<$Res>
    implements $ParkingForDTOCopyWith<$Res> {
  factory _$$ParkingForDTOImplCopyWith(
          _$ParkingForDTOImpl value, $Res Function(_$ParkingForDTOImpl) then) =
      __$$ParkingForDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'Id') int id,
      @JsonKey(name: 'Name') String name,
      @JsonKey(name: 'StartTime') String startTime,
      @JsonKey(name: 'EndTime') String endTime});
}

/// @nodoc
class __$$ParkingForDTOImplCopyWithImpl<$Res>
    extends _$ParkingForDTOCopyWithImpl<$Res, _$ParkingForDTOImpl>
    implements _$$ParkingForDTOImplCopyWith<$Res> {
  __$$ParkingForDTOImplCopyWithImpl(
      _$ParkingForDTOImpl _value, $Res Function(_$ParkingForDTOImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? startTime = null,
    Object? endTime = null,
  }) {
    return _then(_$ParkingForDTOImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkingForDTOImpl extends _ParkingForDTO {
  const _$ParkingForDTOImpl(
      {@JsonKey(name: 'Id') required this.id,
      @JsonKey(name: 'Name') required this.name,
      @JsonKey(name: 'StartTime') required this.startTime,
      @JsonKey(name: 'EndTime') required this.endTime})
      : super._();

  factory _$ParkingForDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkingForDTOImplFromJson(json);

  @override
  @JsonKey(name: 'Id')
  final int id;
  @override
  @JsonKey(name: 'Name')
  final String name;
  @override
  @JsonKey(name: 'StartTime')
  final String startTime;
  @override
  @JsonKey(name: 'EndTime')
  final String endTime;

  @override
  String toString() {
    return 'ParkingForDTO(id: $id, name: $name, startTime: $startTime, endTime: $endTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkingForDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, startTime, endTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkingForDTOImplCopyWith<_$ParkingForDTOImpl> get copyWith =>
      __$$ParkingForDTOImplCopyWithImpl<_$ParkingForDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkingForDTOImplToJson(
      this,
    );
  }
}

abstract class _ParkingForDTO extends ParkingForDTO {
  const factory _ParkingForDTO(
          {@JsonKey(name: 'Id') required final int id,
          @JsonKey(name: 'Name') required final String name,
          @JsonKey(name: 'StartTime') required final String startTime,
          @JsonKey(name: 'EndTime') required final String endTime}) =
      _$ParkingForDTOImpl;
  const _ParkingForDTO._() : super._();

  factory _ParkingForDTO.fromJson(Map<String, dynamic> json) =
      _$ParkingForDTOImpl.fromJson;

  @override
  @JsonKey(name: 'Id')
  int get id;
  @override
  @JsonKey(name: 'Name')
  String get name;
  @override
  @JsonKey(name: 'StartTime')
  String get startTime;
  @override
  @JsonKey(name: 'EndTime')
  String get endTime;
  @override
  @JsonKey(ignore: true)
  _$$ParkingForDTOImplCopyWith<_$ParkingForDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
