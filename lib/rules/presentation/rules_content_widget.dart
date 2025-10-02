import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../../core/widgets/async_value_widget.dart';
import 'controller/rules_controller.dart';

class RulesContentWidget extends ConsumerWidget {
  const RulesContentWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rulesState = ref.watch(rulesControllerProvider);
    return AsyncValueWidget(
        value: rulesState, child: (rules) => HtmlWidget(rules));
  }
}