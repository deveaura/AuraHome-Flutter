import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_styles.dart';

class AuthDropdown<T> extends StatefulWidget {
  final String? name;
  final String label;
  final String hint;
  final T? initialValue;
  final FocusNode? focusNode;
  final Color? fillColor;
  final TextDirection? textDirection;
  final InputDecoration? inputDecoration;
  final List<DropdownMenuItem<T>> items;
  final String? Function(T? value)? validator;
  final void Function(T? value)? onChanged;

  const AuthDropdown({
    super.key,
    this.name,
    required this.label,
    this.hint = '',
    required this.items,
    this.initialValue,
    this.focusNode,
    this.fillColor,
    this.textDirection,
    this.inputDecoration,
    this.validator,
    this.onChanged,
  });

  @override
  State<AuthDropdown<T>> createState() => _AuthDropdownState<T>();
}

class _AuthDropdownState<T> extends State<AuthDropdown<T>> {
  T? _computedInitialValue() {
    // Use provided initialValue, otherwise default to first item's value (if any)
    return widget.initialValue ??
        (widget.items.isNotEmpty ? widget.items.first.value : null);
  }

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
          FormBuilderDropdown<T>(
            name: widget.name ?? widget.label,
            focusNode: widget.focusNode,
            initialValue: _computedInitialValue(),
            items: widget.items,
            validator: widget.validator,
            onChanged: widget.onChanged,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isExpanded: true,
            style: AppStyles.f18w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.6,
            ),
            decoration: widget.inputDecoration ?? _authInputDecoration(context),
            borderRadius: BorderRadius.circular(20.r),
            dropdownColor:
                widget.fillColor ?? Theme.of(context).colorScheme.surface,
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
      contentPadding: EdgeInsets.symmetric(
        vertical: 12.sp,
      ).copyWith(right: 17.sp),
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
