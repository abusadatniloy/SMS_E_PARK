import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/app_constants.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';
import 'package:sms_e_park/parking/data/info_model_dtos.dart';

import '../domain/info_model.dart';

final infoRemoteRepositoryProvider = Provider<InfoRemoteRepositoryImpl>((ref) {
  return InfoRemoteRepositoryImpl(dio: ref.watch(dioProvider));
});

final infoProvider = FutureProvider.autoDispose<Info>((ref) async {
  final repo = ref.watch(infoRemoteRepositoryProvider);
  final result = await AsyncValue.guard(() => repo.fetchInfo());
  if(result.hasError){
    throw result.error!;
  }
  return result.value!;
});

abstract class InfoRemoteRepository{
  Future<Info> fetchInfo();
}

class InfoRemoteRepositoryImpl extends InfoRemoteRepository{
  final Dio dio;

  InfoRemoteRepositoryImpl({required this.dio});
  @override
  Future<Info> fetchInfo() async {
   final response = await dio.get(ApiInfoConstants.info);
   final data = response.data;
   final map = data['Data'];
   final infoDto = InfoDTO.fromJson(map);
   return infoDto.toDomain();
  }

}
