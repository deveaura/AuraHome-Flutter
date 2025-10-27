import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_styles.dart';

class AuthTextFormField extends StatefulWidget {
  final String? name;
  final String hint, label;
  final bool obscureText, readOnly;
  final Color? fillColor;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final Color? prefixIconColor;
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
    this.prefixIcon,
    this.prefixIconColor,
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
            padding: EdgeInsetsDirectional.only(start: 14.w),
            child: Text(
              widget.label,
              style: AppStyles.f13w400.copyWith(
                height: 1.6,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.7),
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
            style: AppStyles.f18w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.6,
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
          Theme.of(context).colorScheme.surface.withValues(alpha: 0.63),
      hint: Text(
        widget.hint,
        textAlign: TextAlign.left,
        style: AppStyles.f18w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          height: 1.6,
        ),
      ),
      errorStyle: AppStyles.errorStyle,
      errorMaxLines: 3,
      contentPadding: EdgeInsets.symmetric(
        vertical: 12.sp,
      ).copyWith(left: 17.sp, right: 10.sp),
      prefixIconConstraints: BoxConstraints.loose(Size(50.sp, 25.sp)),
      prefixIcon: (widget.prefixIcon == null)
          ? null
          : Padding(
              padding: EdgeInsetsDirectional.only(start: 24.sp, end: 5.sp),
              child: SvgPicture.asset(
                widget.prefixIcon!,
                height: 20.sp,
                width: 20.sp,
                colorFilter: ColorFilter.mode(
                  widget.prefixIconColor ??
                      Theme.of(context).colorScheme.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
      suffixIcon: (widget.obscureText)
          ? Padding(
              padding: EdgeInsetsDirectional.only(end: 12.sp),
              child: IconButton(
                onPressed: () => setState(() {
                  _obscureText = !_obscureText;
                }),
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                  shape: CircleBorder(),
                ),
                icon: SvgPicture.asset(
                  (_obscureText) ? VectorAsset.eyeCrossed : VectorAsset.eye,
                  height: 25.sp,
                  width: 25.sp,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.onPrimaryContainer,
                    BlendMode.srcIn,
                  ),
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
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
      ),
    );
  }

  InputBorder _authInputBorder(BuildContext context, {Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(100.r),
      borderSide: BorderSide(
        strokeAlign: BorderSide.strokeAlignInside,
        color: color ?? Theme.of(context).colorScheme.outline,
        width: 1.sp,
      ),
    );
  }
}
