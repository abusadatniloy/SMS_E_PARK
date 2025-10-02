import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:sms_e_park/auth/data/auth_local_repository.dart';
import 'package:sms_e_park/auth/data/auth_remote_repository.dart';
import 'package:sms_e_park/core/app_constants.dart';
import 'package:sms_e_park/core/utils/api_utils.dart';

import '../domain/user_model.dart';

final authApplicationProvider = Provider<AuthApplicationImpl>((ref) {
  final application = AuthApplicationImpl(
      apiUtils: ref.watch(apiUtilsProvider),
      localRepository: ref.watch(authLocalRepositoryProvider),
      remoteRepository: ref.watch(authRemoteRepositoryProvider));

  ref.onDispose((){
    application.dispose();
  });

  return application;
});

final userProvider = FutureProvider.autoDispose<User?>((ref) async {
  final application = ref.watch(authApplicationProvider);
   final user = await application.getUser();
   return user;
});


abstract class AuthApplication {
  Future<bool> isUserLoggedIn();

  Future<User?> getUser();

  Future<AsyncValue<bool>> logIn({required String pinNo});

  Future<AsyncValue<void>> logOut();

  Stream<bool?> logOutStream();


  void dispose();
}

class AuthApplicationImpl extends AuthApplication {
  final ApiUtils apiUtils;
  final AuthLocalRepository localRepository;
  final AuthRemoteRepository remoteRepository;
  late StreamController<bool?> _logoutStream;



  AuthApplicationImpl(
      {required this.apiUtils,
      required this.localRepository,
      required this.remoteRepository,}) {
    _logoutStream = StreamController<bool?>.broadcast();
    apiUtils.tokenExpired = (){
      apiLogOutTrigger();
    };

  }

  @override
  Future<User?> getUser() async{
    final user = await  localRepository.fetchUser();
    if(user.hasValue) {
      return user.value;
    }

    return null;
  }

  @override
  Future<bool> isUserLoggedIn() async {
    final user = await getUser();
    if(user != null){
      apiUtils.addTokenInHeader(user.token);
    }
    return user != null;
  }

  @override
  Future<AsyncValue<bool>> logIn({required String pinNo}) async {
    final logInAttempt = await remoteRepository.fetchUser(pinNo);

    if (logInAttempt.hasError) {
      return AsyncValue.error(logInAttempt.error!, StackTrace.current);
    }
    final saveUserInfoAttempt =
        await localRepository.saveUser(logInAttempt.value!);

    if (saveUserInfoAttempt.hasError) {
      return AsyncValue.error(saveUserInfoAttempt.error!, StackTrace.current);
    }

    apiUtils.addTokenInHeader(logInAttempt.value!.token);

    return const AsyncValue.data(true);
  }

  @override
  Future<AsyncValue<void>> logOut() async {
    return AsyncValue.guard(() async {
      apiUtils.clearTokenInHeader();
      await Hive.box(AppConstants.userBox).clear();
      _logoutStream.add(true);
    });
  }

  @override
  Stream<bool?> logOutStream() {
    return _logoutStream.stream;
  }

  Future<void> apiLogOutTrigger() async {
    if (await isUserLoggedIn()) {
      logOut();
    }
  }

  @override
  void dispose() {
    _logoutStream.close();
  }
}
