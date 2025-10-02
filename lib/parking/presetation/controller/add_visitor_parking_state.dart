import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sms_e_park/parking/domain/visitor_parking_model.dart';

part 'add_visitor_parking_state.freezed.dart';

@freezed
class AddVisitorParkingState with _$AddVisitorParkingState {
  const factory AddVisitorParkingState(
      {required VisitorParking visitorParking,
      required bool submissionLoading,
      required String errorMessage,
      required String successMessage}) = _AddVisitorParkingState;

  factory AddVisitorParkingState.initial() => AddVisitorParkingState(
      visitorParking: VisitorParking.initial(),
      submissionLoading: false,
      errorMessage: '',
      successMessage: '');
}
