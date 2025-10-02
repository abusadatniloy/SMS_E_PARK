import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatefulWidget {
  final String? value;
  final bool readOnly;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String?)? onSaved;
  final void Function(String?)? onTextChanged;
  final String? errorText;
  final TextInputType? inputType;
  final String? Function(String?)? validator;

  const AppTextField(
      {super.key,
        this.maxLines,
        this.maxLength,
        this.value,
        this.onSaved,
        this.errorText,
        this.onTextChanged,
        this.inputType,
        this.validator,
        this.inputFormatters,
        this.readOnly = false});

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late TextEditingController _controller;
  bool _isExternalUpdate = true;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _controller.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != oldWidget.value && _isExternalUpdate) {
      _controller.text = widget.value!;
      _isExternalUpdate = false;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleControllerChanged);
    _controller.dispose();
    super.dispose();
  }

  void _handleControllerChanged() {
    // Set the flag to true whenever the text is changed by the user.
    _isExternalUpdate = true;
    if(widget.onTextChanged != null){
      widget.onTextChanged!(_controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: widget.inputFormatters,
      keyboardType: widget.inputType,
      readOnly: widget.readOnly,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      controller: _controller,
      onSaved: (value) {
        if (widget.onSaved != null) {
          widget.onSaved!(_controller.text);
        }
      },
      validator: widget.validator ??  (value) {
        if (value == null || value.isEmpty) {
          return widget.errorText;
        }
        return null;
      },
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}


