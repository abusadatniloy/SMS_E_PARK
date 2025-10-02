import 'package:freezed_annotation/freezed_annotation.dart';

part 'name_id_model.freezed.dart';

@freezed
class NameIdModel with _$NameIdModel {
  const factory NameIdModel({required int id, required String name}) = _NameIdModel;
  
}
