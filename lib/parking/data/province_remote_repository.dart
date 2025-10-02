import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/app_constants.dart';
import 'package:sms_e_park/core/domain/name_id_model.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';


final provinceRemoteRepositoryProvider =
    Provider<ProvinceRemoteRepository>((ref) {
  return ProvinceRemoteRepositoryImpl(dio: ref.watch(dioProvider));
});

final provincesProvider = FutureProvider.autoDispose<List<NameIdModel>>((ref) async {
  final repo = ref.watch(provinceRemoteRepositoryProvider);
  final result = await AsyncValue.guard(() => repo.fetchProvinces());

  if (result.hasError) {
    throw result.error!;
  }

  return result.value ?? [];
});

abstract class ProvinceRemoteRepository {
  Future<List<NameIdModel>> fetchProvinces();
}

class ProvinceRemoteRepositoryImpl extends ProvinceRemoteRepository{
  final Dio dio;

  ProvinceRemoteRepositoryImpl({required this.dio});
  @override
  Future<List<NameIdModel>> fetchProvinces() async {
    final response = await dio.get(ApiInfoConstants.provinces);
    final data = response.data;
    List provinces = data['Data'];
  List<NameIdModel> provinceList = [];

    for (var province in provinces) {
      provinceList.add(NameIdModel(id: province['Id'], name: province['Name']));

    }
    return provinceList;
  }


}