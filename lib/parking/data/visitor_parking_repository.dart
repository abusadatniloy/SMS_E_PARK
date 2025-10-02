import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/app_constants.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';
import 'package:sms_e_park/parking/data/visitor_parking_dtos.dart';
import 'package:sms_e_park/parking/data/visitor_parking_report_dtos.dart';
import 'package:sms_e_park/parking/domain/visitor_parking_model.dart';
import 'package:sms_e_park/parking/domain/visitor_parking_report_model.dart';

final visitorParkingRepositoryProvider =
    Provider<VisitorParkingRepository>((ref) {
  return VisitorParkingRepositoryImpl(dio: ref.watch(dioProvider));
});

abstract class VisitorParkingRepository {
  Future<AsyncValue<String>> saveVisitorParking(VisitorParking visitorParking);

  Future<AsyncValue<List<VisitorParkingReportModel>>> fetchReports(
      String startDate, String endDate);
}

class VisitorParkingRepositoryImpl extends VisitorParkingRepository {
  final Dio dio;

  VisitorParkingRepositoryImpl({required this.dio});

  @override
  Future<AsyncValue<String>> saveVisitorParking(
      VisitorParking visitorParking) async {
    try{
      final result = await dio.post(ApiInfoConstants.parkingSave,
          data: VisitorParkingDTO.fromDomain(visitorParking).toJson());

      final statusCode = result.data['StatusCode'] as int;

      if(statusCode == 200){
        return AsyncData(result.data['Message'] ?? 'Successfully saved');
      }else{
        return AsyncError(result.data['Error'], StackTrace.current);
      }

    }catch(e){
      return AsyncError('Sorry, the request can not be processed at this moment', StackTrace.current);

    }

  }

  @override
  Future<AsyncValue<List<VisitorParkingReportModel>>> fetchReports(
      String startDate, String endDate) async {
    try{
      final result =
      await dio.get(ApiInfoConstants.parkingReport, queryParameters: {
        'fromDate': startDate,
        'toDate': endDate,
        'pageNumber': 0,
        'pageSize': 10,
        'sortColumn': 'ApartmentNo',
        'sortDirection': 'asc'
      });
      final statusCode = result.data['StatusCode'] as int;
      if(statusCode == 200){
        final list = result.data['Data'] as List;
        final dtos =
        list.map((map) => VisitorParkingReportDTO.fromJson(map)).toList();
        return AsyncData( dtos.map((dto) => dto.toDomain()).toList());
      }else{
        return AsyncError(result.data['Error'], StackTrace.current);
      }
    }catch(e){
      return AsyncError('Sorry, the request can not be processed at this moment', StackTrace.current);

    }

  }
}
