import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/parking/data/parking_for_dtos.dart';

import '../../core/app_constants.dart';
import '../../core/utils/api_utils.dart';
import '../domain/parking_for_model.dart';



// Define the ParkingForRemoteRepository provider
final parkingForRemoteRepositoryProvider = Provider<ParkingForRemoteRepositoryImpl>((ref) {
  return ParkingForRemoteRepositoryImpl(dio: ref.watch(dioProvider));
});

// Define the ParkingFor provider that will fetch the data
final parkingForProvider = FutureProvider.autoDispose<List<ParkingFor>>((ref) async {
  final repo = ref.watch(parkingForRemoteRepositoryProvider);
  final result = await AsyncValue.guard(() => repo.fetchParkingFor());
  if (result.hasError) {
    throw result.error!;
  }
  return result.value!;
});

// Define the abstract repository class
abstract class ParkingForRemoteRepository {
  Future<List<ParkingFor>> fetchParkingFor();
}

// Implement the repository class
class ParkingForRemoteRepositoryImpl extends ParkingForRemoteRepository {
  final Dio dio;

  ParkingForRemoteRepositoryImpl({required this.dio});

  @override
  Future<List<ParkingFor>> fetchParkingFor() async {
    final response = await dio.get(ApiInfoConstants.parkingFor);
    final List<dynamic> dataList = response.data['Data'];
    final parkingForDTOs = dataList.map((json) => ParkingForDTO.fromJson(json as Map<String, dynamic>)).toList();
    final parkingFors = parkingForDTOs.map((dto) => dto.toDomain()).toList();
    return parkingFors;
  }
}
