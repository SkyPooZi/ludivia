import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';
import 'bloc/text_field/text_field_cubit.dart';

class CommonTextField extends StatelessWidget {
  const CommonTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.validator,
    this.keyboardType,
    this.maxLines = 1,
    this.minLines,
    this.prefixText,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.isPassword = false,
    this.inputFormatters,
    this.textInputAction,
    this.autofocus = false,
    this.maxLength,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? minLines;
  final String? prefixText;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  final bool isPassword;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final bool autofocus;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    if (!isPassword) return _field(context, obscure: false, suffix: suffixIcon);
    return BlocBuilder<TextFieldCubit, TextFieldState>(
      builder: (context, state) {
        return _field(
          context,
          obscure: state.isInvisible,
          suffix: IconButton(
            onPressed: () => context.read<TextFieldCubit>().toggleVisible(),
            icon: Icon(
              state.isInvisible
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
          ),
        );
      },
    );
  }

  Widget _field(
    BuildContext context, {
    required bool obscure,
    required Widget? suffix,
  }) {
    final text = Theme.of(context).colorScheme.onSurface;
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: obscure ? 1 : maxLines,
      minLines: minLines,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      obscureText: obscure,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      autofocus: autofocus,
      maxLength: maxLength,
      cursorColor: ColorsResources.yellow,
      style: tsBodyMedium(text, 15),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixText: prefixText,
        suffixIcon: suffix,
        counterText: '',
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }
}
