import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

class CustomTextformfeild extends StatefulWidget {
  const CustomTextformfeild({
    required this.keyboardType,
    required this.controller,
    required this.validator,
    required this.formFieldKey,
    this.borderRadius,
    this.hintText,
    this.labelText,
    this.labelcolor,
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixText,
    this.labelStyle,
    this.isPhoneField = false,
    this.errorText,
    this.onChanged,
    this.hintStyle,
    this.textDirection,
    this.onPrefixTextTap,
    this.passwordIconColor,
    this.contentPaddingVertical,
    this.passwordIconSize,
    this.borderColor,
    this.borderWidth,
    this.borderHeight,
    super.key,
  });

  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final Key? formFieldKey;
  final bool isPassword;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? prefixText;
  final bool isPhoneField;
  final Color? labelcolor;
  final double? borderRadius;
  final String? errorText;
  final void Function(String)? onChanged;
  final TextDirection? textDirection;
  final TextStyle? hintStyle;
  final double? passwordIconSize;
  final Color? passwordIconColor;
  final VoidCallback? onPrefixTextTap;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderHeight;

  final double? contentPaddingVertical;
  final TextStyle? labelStyle;

  @override
  State<CustomTextformfeild> createState() => _CustomTextformfeildState();
}

class _CustomTextformfeildState extends State<CustomTextformfeild> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    bool isRTL = Directionality.of(context) == TextDirection.rtl;

    if (widget.isPhoneField && widget.prefixText != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.labelText != null)
            Padding(
              padding: EdgeInsetsDirectional.only(bottom: 5.h),
              child: Text(
                widget.labelText!,
                style:
                    widget.labelStyle ??
                    titleLargeStyle(
                      color: widget.labelcolor ?? AppColors.primaryColor,
                    ),
              ),
            ),
          Row(
            children: [
              Container(
                width: 55.w,
                height: 55.h,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borderColor),
                  shape: BoxShape.circle,
                  color: AppColors.white,
                ),
                child: Center(
                  child: Text(
                    widget.prefixText!,
                    style: inputTextStyle(color: AppColors.textPrimaryColor),
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(child: _buildTextField(isRTL)),
            ],
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null)
          Padding(
            padding: EdgeInsetsDirectional.only(bottom: 5.h),
            child: Text(
              widget.labelText!,
              style:
                  widget.labelStyle ??
                  getRegularStyle(
                    color: widget.labelcolor ?? AppColors.primaryColor,
                    fontSize: 14.sp,
                  ),
            ),
          ),
        _buildTextField(isRTL),
      ],
    );
  }

  Widget _buildTextField(bool isRTL) {
    final direction =
        widget.textDirection ?? (isRTL ? TextDirection.rtl : TextDirection.ltr);

    return TextFormField(
      key: widget.formFieldKey,
      validator: widget.validator,
      controller: widget.controller,
      onChanged: widget.onChanged,
      autofocus: false,
      obscureText: widget.isPassword ? _obscureText : false,
      textDirection: direction,
      textAlign: direction == TextDirection.rtl
          ? TextAlign.right
          : TextAlign.left,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      style: inputTextStyle(color: AppColors.textPrimaryColor),
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        contentPadding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.w,
          vertical: widget.contentPaddingVertical ?? 14.h,
        ),
        hintStyle:
            widget.hintStyle ??
            bodyMediumStyle(color: AppColors.textLightColor),
        errorText: widget.errorText,
        hintText: widget.hintText,
        errorStyle: labelSmallStyle(
          color: AppColors.errorColor,
        ).copyWith(height: 1.h),
        helperText: null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: BorderSide(
            color: widget.borderColor ?? AppColors.borderColor,
            width: widget.borderWidth ?? 1.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: BorderSide(
            color: widget.borderColor ?? AppColors.borderColor,
            width: widget.borderWidth ?? 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color:
                      widget.passwordIconColor ?? AppColors.textSecondaryColor,
                  size: widget.passwordIconSize ?? 24.sp,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : widget.prefixIcon != null
            ? SizedBox(
                width: 50.w,
                height: 50.h,
                child: Center(child: widget.prefixIcon!),
              )
            : null,
        suffixIconConstraints: BoxConstraints(minWidth: 40.w, minHeight: 40.h),
        prefixIcon: widget.suffixIcon,
      ),
    );
  }
}
