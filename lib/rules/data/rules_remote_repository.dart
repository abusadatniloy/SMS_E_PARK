import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';

import '../../core/app_constants.dart';

final rulesRemoteRepositoryProvider = Provider<RulesRemoteRepository>((ref) {
  return RulesRemoteRepositoryImpl(dio: ref.watch(dioProvider));
});

class RulesNotifier extends StateNotifier<AsyncValue<String>> {
  final RulesRemoteRepository repository;

  RulesNotifier(this.repository) : super(const AsyncLoading()) {
    _getRules();
  }

  void _getRules() async {
    state = await repository.fetchRulesContent();
  }
}

abstract class RulesRemoteRepository {
  Future<AsyncValue<String>> fetchRulesContent();
}

class RulesRemoteRepositoryImpl extends RulesRemoteRepository {
  final Dio dio;

  RulesRemoteRepositoryImpl({required this.dio});

  @override
  Future<AsyncValue<String>> fetchRulesContent() async {
    try {
      final result = await dio.get(ApiInfoConstants.buildingRules);
      final statusCode = result.data['StatusCode'] as int;
      if (statusCode == 200) {
        return AsyncData(result.data['Data']['Rules']);
      } else {
        return AsyncError(result.data['Error'], StackTrace.current);
      }
    } catch (e) {
      return AsyncError(
          'Sorry, the request can not be processed at this moment',
          StackTrace.current);
    }
  }
}
