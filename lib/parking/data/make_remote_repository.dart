import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/app_constants.dart';
import 'package:sms_e_park/core/domain/name_id_model.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';

final carMakesRepositoryProvider = Provider<CarMakesRemoteRepository>((ref) {
  return CarMakesRemoteRepositoryImpl(dio: ref.watch(dioProvider));
});

final carMakesProvider = FutureProvider.autoDispose<List<NameIdModel>>((ref) async {
  final repo = ref.watch(carMakesRepositoryProvider);
  final result = await AsyncValue.guard(() => repo.fetchCarMakes());

  if (result.hasError) {
    throw result.error!;
  }

  return result.value ?? [];
});

abstract class CarMakesRemoteRepository {
  Future<List<NameIdModel>> fetchCarMakes();
  Future<AsyncValue<String>> addCarMake(String vehicleName);
}

class CarMakesRemoteRepositoryImpl extends CarMakesRemoteRepository{
  final Dio dio;

  CarMakesRemoteRepositoryImpl({required this.dio});
  @override
  Future<List<NameIdModel>> fetchCarMakes() async {
    final response = await dio.get(ApiInfoConstants.carMakes);
    final data = response.data;
    List provinces = data['Data'];
    List<NameIdModel> provinceList = [];

    for (var province in provinces) {
      provinceList.add(NameIdModel(id: province['Id'], name: province['Name']));

    }
    return provinceList;
  }

  @override
  Future<AsyncValue<String>> addCarMake(String vehicleName) async{
   try{
     final result = await dio.post(ApiInfoConstants.createVehicle, data: {'VehicleName': vehicleName});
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


}