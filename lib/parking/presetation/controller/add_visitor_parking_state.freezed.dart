// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_visitor_parking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AddVisitorParkingState {
  VisitorParking get visitorParking => throw _privateConstructorUsedError;
  bool get submissionLoading => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  String get successMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $AddVisitorParkingStateCopyWith<AddVisitorParkingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddVisitorParkingStateCopyWith<$Res> {
  factory $AddVisitorParkingStateCopyWith(AddVisitorParkingState value,
          $Res Function(AddVisitorParkingState) then) =
      _$AddVisitorParkingStateCopyWithImpl<$Res, AddVisitorParkingState>;
  @useResult
  $Res call(
      {VisitorParking visitorParking,
      bool submissionLoading,
      String errorMessage,
      String successMessage});

  $VisitorParkingCopyWith<$Res> get visitorParking;
}

/// @nodoc
class _$AddVisitorParkingStateCopyWithImpl<$Res,
        $Val extends AddVisitorParkingState>
    implements $AddVisitorParkingStateCopyWith<$Res> {
  _$AddVisitorParkingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? visitorParking = null,
    Object? submissionLoading = null,
    Object? errorMessage = null,
    Object? successMessage = null,
  }) {
    return _then(_value.copyWith(
      visitorParking: null == visitorParking
          ? _value.visitorParking
          : visitorParking // ignore: cast_nullable_to_non_nullable
              as VisitorParking,
      submissionLoading: null == submissionLoading
          ? _value.submissionLoading
          : submissionLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      successMessage: null == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $VisitorParkingCopyWith<$Res> get visitorParking {
    return $VisitorParkingCopyWith<$Res>(_value.visitorParking, (value) {
      return _then(_value.copyWith(visitorParking: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AddVisitorParkingStateImplCopyWith<$Res>
    implements $AddVisitorParkingStateCopyWith<$Res> {
  factory _$$AddVisitorParkingStateImplCopyWith(
          _$AddVisitorParkingStateImpl value,
          $Res Function(_$AddVisitorParkingStateImpl) then) =
      __$$AddVisitorParkingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {VisitorParking visitorParking,
      bool submissionLoading,
      String errorMessage,
      String successMessage});

  @override
  $VisitorParkingCopyWith<$Res> get visitorParking;
}

/// @nodoc
class __$$AddVisitorParkingStateImplCopyWithImpl<$Res>
    extends _$AddVisitorParkingStateCopyWithImpl<$Res,
        _$AddVisitorParkingStateImpl>
    implements _$$AddVisitorParkingStateImplCopyWith<$Res> {
  __$$AddVisitorParkingStateImplCopyWithImpl(
      _$AddVisitorParkingStateImpl _value,
      $Res Function(_$AddVisitorParkingStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? visitorParking = null,
    Object? submissionLoading = null,
    Object? errorMessage = null,
    Object? successMessage = null,
  }) {
    return _then(_$AddVisitorParkingStateImpl(
      visitorParking: null == visitorParking
          ? _value.visitorParking
          : visitorParking // ignore: cast_nullable_to_non_nullable
              as VisitorParking,
      submissionLoading: null == submissionLoading
          ? _value.submissionLoading
          : submissionLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      successMessage: null == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AddVisitorParkingStateImpl implements _AddVisitorParkingState {
  const _$AddVisitorParkingStateImpl(
      {required this.visitorParking,
      required this.submissionLoading,
      required this.errorMessage,
      required this.successMessage});

  @override
  final VisitorParking visitorParking;
  @override
  final bool submissionLoading;
  @override
  final String errorMessage;
  @override
  final String successMessage;

  @override
  String toString() {
    return 'AddVisitorParkingState(visitorParking: $visitorParking, submissionLoading: $submissionLoading, errorMessage: $errorMessage, successMessage: $successMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddVisitorParkingStateImpl &&
            (identical(other.visitorParking, visitorParking) ||
                other.visitorParking == visitorParking) &&
            (identical(other.submissionLoading, submissionLoading) ||
                other.submissionLoading == submissionLoading) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, visitorParking,
      submissionLoading, errorMessage, successMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddVisitorParkingStateImplCopyWith<_$AddVisitorParkingStateImpl>
      get copyWith => __$$AddVisitorParkingStateImplCopyWithImpl<
          _$AddVisitorParkingStateImpl>(this, _$identity);
}

abstract class _AddVisitorParkingState implements AddVisitorParkingState {
  const factory _AddVisitorParkingState(
      {required final VisitorParking visitorParking,
      required final bool submissionLoading,
      required final String errorMessage,
      required final String successMessage}) = _$AddVisitorParkingStateImpl;

  @override
  VisitorParking get visitorParking;
  @override
  bool get submissionLoading;
  @override
  String get errorMessage;
  @override
  String get successMessage;
  @override
  @JsonKey(ignore: true)
  _$$AddVisitorParkingStateImplCopyWith<_$AddVisitorParkingStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
