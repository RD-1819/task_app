// ignore_for_file: camel_case_types, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class appTextField extends StatefulWidget {
  TextEditingController controller;
  String? Function(String?)? validator;
  Function(String)? onChanged;
  Function()? onTap;
  int? maxLength;
  int? maxLines;
  String hintText;
  int? minLines;
  double? textSize;
  double? hintSize;
  FontWeight? textWeight;
  FontWeight? hintWeight;
  Color? textColor;
  Color? hintColor;
  IconData? prefix;
  TextInputAction? textInputAction;
  TextInputType? textInputType;
  BorderRadius? borderRadius;
  BorderSide? borderSide;
  EdgeInsets? contentPadding;
  double? prefixWidth;
  double? suffixWidth;
  Color? fillColor;
  Widget? suffixWidget;
  bool suffix;
  bool obsecure;
  bool readOnly;

  appTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.validator,
    this.maxLength,
    this.onChanged,
    this.onTap,
    this.prefix,
    this.textInputAction,
    this.textInputType,
    this.borderRadius,
    this.borderSide,
    this.contentPadding,
    this.prefixWidth,
    this.suffixWidth,
    this.fillColor,
    this.textColor,
    this.textSize,
    this.textWeight,
    this.hintColor,
    this.hintSize,
    this.hintWeight,
    this.minLines,
    this.suffixWidget,
    this.maxLines = 1,
    this.suffix = false,
    this.obsecure = false,
    this.readOnly = false,
  });

  @override
  State<appTextField> createState() => _appTextFieldState();
}

class _appTextFieldState extends State<appTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorColor: AppColors.black,
      textInputAction: widget.textInputAction ?? TextInputAction.done,
      obscuringCharacter: '*',
      obscureText: widget.obsecure,
      keyboardType: widget.textInputType,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      inputFormatters: [
        LengthLimitingTextInputFormatter(widget.maxLength),
      ],
      readOnly: widget.readOnly,
      onChanged: widget.onChanged,
      validator: widget.validator,
      onTap: widget.onTap,
      style: GoogleFonts.plusJakartaSans(
        textStyle: TextStyle(
          fontSize: widget.textSize ?? 16.sp,
          fontWeight: widget.textWeight ?? FontWeight.w700,
          color: widget.textColor ?? AppColors.black,
        ),
      ),
      decoration: InputDecoration(
        contentPadding: widget.contentPadding ??
            EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
        filled: widget.fillColor != null,
        fillColor: widget.fillColor,
        errorStyle: const TextStyle(height: 0),
        hintText: widget.hintText,
        hintStyle: GoogleFonts.plusJakartaSans(
          textStyle: TextStyle(
            fontSize: widget.hintSize ?? 16.sp,
            fontWeight: widget.hintWeight ?? FontWeight.w400,
            color: widget.hintColor ?? AppColors.grey,
          ),
        ),
        prefixIconConstraints: widget.prefix == null
            ? BoxConstraints(
                maxHeight: 0,
                maxWidth: widget.prefixWidth ?? 0,
              )
            : BoxConstraints(
                maxHeight: 25.h,
                maxWidth: 60.w,
              ),
        prefixIcon: widget.prefix == null
            ? Container()
            : Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Icon(
                  widget.prefix!,
                  size: 25.sp,
                  color: AppColors.black,
                ),
              ),
        suffixIconConstraints: widget.suffix
            ? BoxConstraints(
                maxWidth: widget.suffixWidth ?? 60.w,
              )
            : BoxConstraints(
                maxHeight: 0,
                maxWidth: widget.suffixWidth ?? 20.w,
              ),
        suffixIcon: widget.suffix
            ? widget.suffixWidget ??
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: InkWell(
                    onTap: () {
                      widget.obsecure = !widget.obsecure;
                      setState(() {});
                    },
                    child: Icon(
                      widget.obsecure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 25.sp,
                      color: AppColors.black,
                    ),
                  ),
                )
            : Container(),
        enabledBorder: OutlineInputBorder(
          borderRadius: widget.borderRadius ?? BorderRadius.circular(8.r),
          borderSide: widget.borderSide ??
              BorderSide(
                color: AppColors.grey,
                width: 1.w,
              ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: widget.borderRadius ?? BorderRadius.circular(8.r),
          borderSide: widget.borderSide ??
              BorderSide(
                color: AppColors.grey,
                width: 1.w,
              ),
        ),
        border: OutlineInputBorder(
          borderRadius: widget.borderRadius ?? BorderRadius.circular(8.r),
          borderSide: widget.borderSide ??
              BorderSide(
                color: AppColors.grey,
                width: 1.w,
              ),
        ),
      ),
    );
  }
}
