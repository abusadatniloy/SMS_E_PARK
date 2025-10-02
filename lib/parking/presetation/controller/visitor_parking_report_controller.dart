import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/utils/date_time_util.dart';
import 'package:sms_e_park/parking/domain/visitor_parking_report_model.dart';

import '../../data/visitor_parking_repository.dart';

final visitorParkingReportProvider = StateNotifierProvider.autoDispose<
    VisitorParkingReportNotifier,
    AsyncValue<List<VisitorParkingReportModel>>>((ref) {
  return VisitorParkingReportNotifier(
      ref.watch(visitorParkingRepositoryProvider));
});

class VisitorParkingReportNotifier
    extends StateNotifier<AsyncValue<List<VisitorParkingReportModel>>> {
  final VisitorParkingRepository repository;

  VisitorParkingReportNotifier(this.repository) : super(const AsyncData([]));

  Future<void> getReport(DateTime startDate, DateTime endDate) async {
    state = const AsyncLoading();
    final result = await repository.fetchReports(
        startDate.toSubmitText(), endDate.toSubmitText());
    state = result;
  }
}
