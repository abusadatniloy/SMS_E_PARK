// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parking_for_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ParkingFor {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ParkingForCopyWith<ParkingFor> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkingForCopyWith<$Res> {
  factory $ParkingForCopyWith(
          ParkingFor value, $Res Function(ParkingFor) then) =
      _$ParkingForCopyWithImpl<$Res, ParkingFor>;
  @useResult
  $Res call({int id, String name, String startTime, String endTime});
}

/// @nodoc
class _$ParkingForCopyWithImpl<$Res, $Val extends ParkingFor>
    implements $ParkingForCopyWith<$Res> {
  _$ParkingForCopyWithImpl(this._value, this._then);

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
abstract class _$$ParkingForImplCopyWith<$Res>
    implements $ParkingForCopyWith<$Res> {
  factory _$$ParkingForImplCopyWith(
          _$ParkingForImpl value, $Res Function(_$ParkingForImpl) then) =
      __$$ParkingForImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String startTime, String endTime});
}

/// @nodoc
class __$$ParkingForImplCopyWithImpl<$Res>
    extends _$ParkingForCopyWithImpl<$Res, _$ParkingForImpl>
    implements _$$ParkingForImplCopyWith<$Res> {
  __$$ParkingForImplCopyWithImpl(
      _$ParkingForImpl _value, $Res Function(_$ParkingForImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? startTime = null,
    Object? endTime = null,
  }) {
    return _then(_$ParkingForImpl(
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

class _$ParkingForImpl implements _ParkingFor {
  const _$ParkingForImpl(
      {required this.id,
      required this.name,
      required this.startTime,
      required this.endTime});

  @override
  final int id;
  @override
  final String name;
  @override
  final String startTime;
  @override
  final String endTime;

  @override
  String toString() {
    return 'ParkingFor(id: $id, name: $name, startTime: $startTime, endTime: $endTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkingForImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, startTime, endTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkingForImplCopyWith<_$ParkingForImpl> get copyWith =>
      __$$ParkingForImplCopyWithImpl<_$ParkingForImpl>(this, _$identity);
}

abstract class _ParkingFor implements ParkingFor {
  const factory _ParkingFor(
      {required final int id,
      required final String name,
      required final String startTime,
      required final String endTime}) = _$ParkingForImpl;

  @override
  int get id;
  @override
  String get name;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  @JsonKey(ignore: true)
  _$$ParkingForImplCopyWith<_$ParkingForImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
