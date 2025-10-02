import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:sms_e_park/core/app_constants.dart';

final hiveUtilsProvider = Provider<HiveUtils>((ref) => HiveUtils());
class HiveUtils {
  Future<AsyncValue> saveData(
      {required Box dbBox, required String key, required dynamic data}) {
    return AsyncValue.guard(() {
      return dbBox.put(key, data);
    });
    // try {
    //   dbBox.put(key, data);
    //   return const AsyncValue.data(null);
    // } catch (e) {
    //   return AsyncValue.error(e.toString(), StackTrace.current);
    // }
  }

  AsyncValue<List<T>> getListData<T>(
      {required Box dbBox, required String key}) {
    try {
      final List<T> list = dbBox.get(key)?.cast<T>() ?? [];
      return AsyncValue.data(list);
    } catch (e) {
      return AsyncValue.error(e.toString(), StackTrace.current);
    }
  }

  AsyncValue<T> getData<T>({required Box dbBox, required String key}) {
    try {
      final data = dbBox.get(key);
      if(data == null){
        return AsyncValue.error(AppConstants.genericErrorMessage, StackTrace.current);
      }
      return AsyncValue.data(data);
    } catch (e) {
      return AsyncValue.error(e.toString(), StackTrace.current);
    }
  }
}
