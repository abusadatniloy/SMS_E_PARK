import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/utils/date_time_util.dart';
import 'package:sms_e_park/parking/data/visitor_parking_repository.dart';
import 'package:sms_e_park/parking/domain/parking_for_model.dart';
import 'package:sms_e_park/parking/domain/visitor_parking_model.dart';
import 'package:sms_e_park/parking/presetation/controller/add_visitor_parking_state.dart';

import '../../domain/info_model.dart';

final addVisitorParkingProvider = StateNotifierProvider.autoDispose<
    AddVisitorParkingController, AddVisitorParkingState>((ref) {
  return AddVisitorParkingController(
      ref.watch(visitorParkingRepositoryProvider));
});

class AddVisitorParkingController
    extends StateNotifier<AddVisitorParkingState> {
  AddVisitorParkingController(this.visitorParkingRepository)
      : super(AddVisitorParkingState.initial());

  final VisitorParkingRepository visitorParkingRepository;

  var _dayLimit = 0;
  var _nightLimit = 0;
  var _allDayLimit = 0;

  void onGetInfo(Info info) {
    _dayLimit = info.allocateDay - info.takenDay;
    _nightLimit = info.allocateNight - info.takenNight;
    _allDayLimit = info.allocateAllDay - info.takenAllDay;
    state = state.copyWith(
        visitorParking: state.visitorParking.copyWith(
      pinNo: info.pinNo,
      pinId: info.pinId,
      name: info.name,
      suiteNo: info.suiteNo,
      email: info.email,
      phone: info.phone,
      allocateAllDay: info.allocateAllDay,
      allocateDay: info.allocateDay,
      allocateNight: info.allocateNight,
      takenDay: info.takenDay,
      takenAllDay: info.takenAllDay,
      takenNight: info.takenNight,
      parkingMonth: info.parkingMonth,
    ));
  }

  void onSavePlateNumber(String value) {
    _updateVisitorParking(state.visitorParking.copyWith(plateNo: value));
  }

  void onSaveProvinceId(int id) {
    _updateVisitorParking(state.visitorParking.copyWith(provinceId: id));

  }

  void onSaveCarMakeId(int id) {
    _updateVisitorParking(state.visitorParking.copyWith(makeId: id));
  }

  void onSaveModelName(String value) {
    _updateVisitorParking(state.visitorParking.copyWith(model: value));
  }

  void onSaveReadRules(bool isReadRule) {
    _updateVisitorParking(state.visitorParking.copyWith(isReadRules: isReadRule));
  }

  void onChangeParkingFor(ParkingFor parkingFor) {
    DateTime? startDate = _calculateStartDate(parkingFor);
     _updateVisitorParking(state.visitorParking.copyWith(startTime: parkingFor.startTime,
         endTime: parkingFor.endTime,
         parkingFor: parkingFor.name,
         startDate: startDate,
         noQty: -1,
         endDate: null));

  }

  DateTime? calculateEndDateLimit() {
    DateTime? dateTime;
    var parkingFor = state.visitorParking.parkingFor.toLowerCase();
    if (parkingFor == 'day') {
      if(_dayLimit <= 0){
        return null;
      }
      dateTime = state.visitorParking.startDate!.add(Duration(days: _dayLimit - 1));
    } else if (parkingFor == 'night') {
      if(_nightLimit <= 0){
        return null;
      }
      dateTime = state.visitorParking.startDate!.add(Duration(days: _nightLimit));
    } else {
      if(_allDayLimit <= 0){
        return null;
      }
      dateTime = state.visitorParking.startDate!.add(Duration(days: _allDayLimit - 1));
    }
    return dateTime;
  }

  void onChangeStartDate(DateTime dateTime) {
    _updateVisitorParking(state.visitorParking.copyWith(startDate: dateTime, endDate: null, noQty: -1));

  }

  void onChangeEndDate(DateTime dateTime) {
    int count = _countTotalDays(dateTime);
    _updateVisitorParking(state.visitorParking.copyWith(endDate: dateTime, noQty: count));

  }

  Future<AsyncValue<String>> onSubmit() {
    _updateVisitorParking(state.visitorParking.copyWith(applyTime: DateTimeUtil.applyTimeForServer()));
    return visitorParkingRepository.saveVisitorParking(state.visitorParking);
  }

  DateTime _calculateStartDate(ParkingFor parkingFor) {
    final startTimeDate = DateTimeUtil.parseTime(parkingFor.startTime);
    var endTimeDate = DateTimeUtil.parseTime(parkingFor.endTime);
    if (endTimeDate.isBefore(startTimeDate)) {
      endTimeDate = endTimeDate.add(const Duration(days: 1));
    }

    final now = DateTime.now();
    DateTime? startDate;
    if (now.isAfter(endTimeDate)) {
      startDate = now.add(const Duration(days: 1));
    } else {
      startDate = now;
    }
    return startDate;
  }

  int _countTotalDays(DateTime dateTime) {
    final startDate = state.visitorParking.startDate!.copyWith(
        hour: 0, minute: 0, second: 0, millisecond: 0, microsecond: 0);
    final endDate = dateTime.copyWith(hour: 0, minute: 0, second: 0);
    final difference = endDate.difference(startDate).inDays;
    bool isNight = state.visitorParking.parkingFor.toLowerCase() == 'night';
    var count = isNight ? difference : difference + 1;
    return count;
  }

  void _updateVisitorParking(VisitorParking visitorParking){
    state = state.copyWith(visitorParking: visitorParking);
  }
}
