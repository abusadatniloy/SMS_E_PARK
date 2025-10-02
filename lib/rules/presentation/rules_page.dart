import 'package:flutter/cupertino.dart';
import 'package:sms_e_park/rules/presentation/rules_content_widget.dart';

class RulesPage extends StatelessWidget {
  const RulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: RulesContentWidget(),
    );
  }
}
