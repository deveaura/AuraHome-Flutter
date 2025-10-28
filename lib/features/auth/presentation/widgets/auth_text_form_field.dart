import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_styles.dart';

class AuthTextFormField extends StatefulWidget {
  final String? name;
  final String hint, label;
  final bool obscureText, readOnly;
  final Color? fillColor;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final InputDecoration? inputDecoration;
  final String? Function(String? value)? validator;
  final void Function()? onTap;
  final void Function(PointerDownEvent event)? onTapOutside;
  final void Function(String? value)? onSubmitted;
  final void Function(String? value)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  const AuthTextFormField({
    super.key,

    /// Name of the field in the form. If not provided, [label] will be used as the name.
    this.name,
    required this.label,
    this.hint = "",
    this.controller,
    this.focusNode,
    this.obscureText = false,
    this.readOnly = false,
    this.fillColor,
    this.textDirection,
    this.inputDecoration,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.onTap,
    this.onTapOutside,
    this.onSubmitted,
    this.onChanged,
    this.inputFormatters,
  });

  @override
  State<AuthTextFormField> createState() => _AuthTextFormFieldState();
}

class _AuthTextFormFieldState extends State<AuthTextFormField> {
  bool _obscureText;

  _AuthTextFormFieldState() : _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              widget.label,
              style: AppStyles.f14w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          FormBuilderTextField(
            name: widget.name ?? widget.label,
            focusNode: widget.focusNode,
            controller: widget.controller,
            obscureText: (widget.obscureText) ? _obscureText : false,
            readOnly: widget.readOnly,
            keyboardType: widget.keyboardType,
            validator: widget.validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: widget.inputFormatters,
            onTap: widget.onTap,
            onTapOutside: widget.onTapOutside,
            onSubmitted: widget.onSubmitted,
            onChanged: widget.onChanged,
            magnifierConfiguration: TextMagnifierConfiguration.disabled,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.9),
            ),
            textDirection: widget.textDirection,
            decoration: widget.inputDecoration ?? _authInputDecoration(context),
          ),
        ],
      ),
    );
  }

  InputDecoration _authInputDecoration(BuildContext context) {
    return InputDecoration(
      filled: true,
      fillColor:
          widget.fillColor ??
          Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03),
      hint: Text(
        widget.hint,
        textAlign: TextAlign.left,
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
      errorStyle: AppStyles.errorStyle,
      errorMaxLines: 3,
      contentPadding: EdgeInsets.symmetric(vertical: 4.sp, horizontal: 12.sp),
      suffixIcon: (widget.obscureText)
          ? Padding(
              padding: EdgeInsetsDirectional.only(end: 6.sp),
              child: IconButton(
                onPressed: () => setState(() {
                  _obscureText = !_obscureText;
                }),
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                  shape: CircleBorder(),
                ),
                icon: Icon(
                  (_obscureText) ? LucideIcons.eyeOff : LucideIcons.eye,
                  size: 20.sp,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.9),
                ),
              ),
            )
          : (widget.suffixIcon != null)
          ? widget.suffixIcon
          : null,
      border: _authInputBorder(context),
      enabledBorder: _authInputBorder(context),
      focusedBorder: _authInputBorder(
        context,
        color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.5),
      ),
    );
  }

  InputBorder _authInputBorder(BuildContext context, {Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(6.r),
      borderSide: BorderSide(
        strokeAlign: BorderSide.strokeAlignInside,
        color:
            color ??
            Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        width: 1.r,
      ),
    );
  }
}
