import 'package:flutter/material.dart';
import 'package:sms_e_park/app_theme.dart';

class AppDropdown<T> extends StatelessWidget {
  final String Function(T) onText;
  final void Function(T) onSelectValue;
  final List<T> items;
  final String? errorText;
  final  void Function(T?)? onSaved;

  const AppDropdown({super.key, required this.onText, required this.onSelectValue, required this.items,  this.errorText,  this.onSaved});

  @override
  Widget build(BuildContext context) {
    return   DropdownButtonFormField<T>(
        hint: Text(
          '--Select--',
          style: context
              .getTextTheme()
              .labelMedium
              ?.copyWith(color: Colors.grey),
        ),
        icon: const Icon(Icons.keyboard_arrow_down_outlined),
        validator: (value){
          if(value == null){
            return errorText;
          }
          return null;
        },
        onSaved: onSaved,
        decoration: const InputDecoration(
            contentPadding:
            EdgeInsets.symmetric(vertical: 4, horizontal: 8)),
        padding: EdgeInsets.zero,
        items: items
            .map<DropdownMenuItem<T>>((T model) {
              final text = onText(model);
          return DropdownMenuItem<T>(
            value: model,
            child: Text(
              text,
              style: context.getTextTheme().labelMedium,
            ),
          );
        }).toList(),
        onChanged: (value) {
          onSelectValue(value as T);
        });
  }
}
