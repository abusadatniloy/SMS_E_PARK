import 'package:flutter/material.dart';

class AppCheckboxFormField extends FormField<bool> {
  AppCheckboxFormField(
      {super.key,
      Widget? title,
      super.onSaved,
      super.validator,
      bool super.initialValue = false,
      bool autoValidate = false})
      : super(builder: (FormFieldState<bool> state) {
          return Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: state.value,
                        onChanged: state.didChange,
                      )),
                  if (title != null) title,
                ],
              ),
              if (state.hasError)
                Builder(
                  builder: (BuildContext context) => Text(
                    state.errorText ?? "",
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                )
            ],
          );
          /*return ListTileTheme(
          horizontalTitleGap: 0,
          contentPadding: EdgeInsets.zero,
          child: CheckboxListTile(
            dense: state.hasError,
            title: title,
            contentPadding: EdgeInsets.zero,
            value: state.value,
            onChanged: state.didChange,
            subtitle: state.hasError
                ? Builder(
              builder: (BuildContext context) => Text(
                state.errorText ?? "",
                style: TextStyle(
                    color: Theme.of(context).colorScheme.error),
              ),
            )
                : null,
            controlAffinity: ListTileControlAffinity.leading,
          ),
        );*/
        });
}
