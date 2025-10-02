import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:sms_e_park/auth/domain/user_model.dart';
import 'package:sms_e_park/core/app_constants.dart';

import '../../core/utils/hive_utils.dart';

final authLocalRepositoryProvider = Provider<AuthLocalRepository>((ref) {
  return AuthLocalRepositoryImpl(
    hiveUtils: ref.watch(hiveUtilsProvider),
    dbBox: Hive.box(AppConstants.userBox),
  );
});

abstract class AuthLocalRepository {
  Future<AsyncValue<User>> fetchUser();

  Future<AsyncValue<void>> saveUser(User user);
}

class AuthLocalRepositoryImpl extends AuthLocalRepository {
  final _kUserKey = 'user-key';
  final HiveUtils hiveUtils;
  final Box dbBox;

  AuthLocalRepositoryImpl({required this.hiveUtils, required this.dbBox});

  @override
  Future<AsyncValue<User>> fetchUser() async {
    return hiveUtils.getData<User>(dbBox: dbBox, key: _kUserKey);
  }

  @override
  Future<AsyncValue<void>> saveUser(User user) {
    return hiveUtils.saveData(dbBox: dbBox, key: _kUserKey, data: user);
  }
}
