import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/rules_remote_repository.dart';

final rulesControllerProvider = StateNotifierProvider.autoDispose<RulesNotifier, AsyncValue<String>>((ref) {
  return RulesNotifier(ref.watch(rulesRemoteRepositoryProvider));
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