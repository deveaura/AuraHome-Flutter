import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_styles.dart';

class CustomTextFormField extends StatefulWidget {
  final String hint;
  final String? name;
  final bool obscureText, readOnly;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final Color? prefixIconColor;
  final TextInputType? keyboardType;
  final InputDecoration? inputDecoration;
  final String? Function(String? value)? validator;
  final void Function()? onTap;
  final void Function(PointerDownEvent event)? onTapOutside;
  final void Function(String? value)? onSubmitted;
  final void Function(String? value)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  const CustomTextFormField({
    super.key,
    required this.hint,
    this.name,
    this.controller,
    this.focusNode,
    this.obscureText = false,
    this.readOnly = false,
    this.prefixIcon,
    this.prefixIconColor,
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
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _obscureText;

  _CustomTextFormFieldState() : _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: FormBuilderTextField(
        name: (widget.name == null) ? widget.hint : widget.name!,
        focusNode: widget.focusNode,
        controller: widget.controller,
        obscureText: widget.obscureText,
        readOnly: widget.readOnly,
        keyboardType: widget.keyboardType,
        style: AppStyles.f12w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
        validator: widget.validator,
        inputFormatters: widget.inputFormatters,
        onTap: widget.onTap,
        onTapOutside: widget.onTapOutside,
        onSubmitted: widget.onSubmitted,
        onChanged: widget.onChanged,
        magnifierConfiguration: TextMagnifierConfiguration.disabled,
        decoration:
            widget.inputDecoration ??
            InputDecoration(
              hintText: widget.hint,
              prefixIconConstraints: BoxConstraints.loose(Size(50.sp, 25.sp)),
              prefixIcon: (widget.prefixIcon == null)
                  ? null
                  : Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: 24.sp,
                        end: 5.sp,
                      ),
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
                        padding: EdgeInsets.zero,
                        icon: SvgPicture.asset(
                          (_obscureText)
                              ? VectorAsset.eyeCrossed
                              : VectorAsset.eye,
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
            ),
      ),
    );
  }
}
