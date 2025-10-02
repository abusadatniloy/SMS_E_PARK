import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/auth/application/auth_application.dart';

final loginNotifierProvider = StateNotifierProvider<LoginNotifier,
    AsyncValue<bool?>>((ref) {
  return LoginNotifier(ref.watch(authApplicationProvider));
});


class LoginNotifier extends StateNotifier<AsyncValue<bool?>>{
  final AuthApplication authApplication;

  LoginNotifier(this.authApplication): super(const AsyncData(null));


  Future<void> login(String pinNo) async {
    state = const AsyncLoading();
   state = await authApplication.logIn(pinNo: pinNo);
  }




}