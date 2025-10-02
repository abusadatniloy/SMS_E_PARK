import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';
import 'package:sms_e_park/user_account/data/dtos.dart';

import '../../core/app_constants.dart';
import '../domain/models.dart';

final userAccountRemoteRepositoryProvider = Provider<UserAccountRemoteRepository>((ref) {
  return UserAccountRepositoryImpl(dio: ref.watch(dioProvider));
});

final userAccountFetchProvider = FutureProvider.autoDispose<UserAccount>((ref) async {
  final repo = ref.watch(userAccountRemoteRepositoryProvider);
  final result = await AsyncValue.guard(() => repo.fetchUserAccount());
  if(result.hasError){
    throw result.error!;
  }
  return result.value!;
});

abstract class UserAccountRemoteRepository{
  Future<UserAccount> fetchUserAccount();
  Future<AsyncValue<String>> saveUserAccount(UserAccount account, String pinId);
}

class UserAccountRepositoryImpl extends UserAccountRemoteRepository{
  final Dio dio;

  UserAccountRepositoryImpl({required this.dio});

  @override
  Future<UserAccount> fetchUserAccount() async {
    final response = await dio.get(ApiInfoConstants.userAccount);
    final data = response.data;
    final map = data['Data'];

    if(map is Map<String, dynamic>){
      final accountDto = UserAccountDTO.fromJson(map);
      return accountDto.toDomain();
    }else{
      return UserAccount.initial();
    }

  }

  @override
  Future<AsyncValue<String>> saveUserAccount(UserAccount account, String pinId) async {
    try{
      var accountMap = UserAccountDTO.fromDomain(account).toJson();
      accountMap.addAll({'NewPinNo': pinId});
      final result = await dio.post(ApiInfoConstants.userAccountSave, data: accountMap);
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