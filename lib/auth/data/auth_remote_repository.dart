import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/auth/data/user_dtos.dart';
import 'package:sms_e_park/core/app_constants.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';

import '../domain/user_model.dart';

final authRemoteRepositoryProvider = Provider<AuthRemoteRepository>((ref) {
  return AuthRemoteRepositoryImpl(dio: ref.watch(dioProvider));
});

abstract class AuthRemoteRepository {
  Future<AsyncValue<User>> fetchUser(String pinNo);
}

class AuthRemoteRepositoryImpl extends AuthRemoteRepository {
  final Dio dio;

  AuthRemoteRepositoryImpl({required this.dio});

  @override
  Future<AsyncValue<User>> fetchUser(String pinNo) async {
    try {
      final result =
          await dio.post(ApiInfoConstants.login, data: {'pinno': pinNo});

      return AsyncData(UserDTOs.fromJson(result.data).toDomain());

    } catch (e) {
      final error = e as DioException;
      final errorMap = error.response?.data;


      return AsyncError(
          errorMap?['Error'] ?? 'Sorry, the request can not be processed at this moment',
          StackTrace.current);
    }
  }
}
