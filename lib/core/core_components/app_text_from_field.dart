import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../consts/color_const.dart';

class AppTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hint;
  final Widget? icon;
  final bool isPass;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final int maxLines;
  final EdgeInsets padding;

  const AppTextFormField({
    super.key,
    this.controller,
    this.hint,
    this.icon,
    this.isPass = false,
    this.validator,
    this.keyboardType,
    this.maxLines = 1,
    this.padding = EdgeInsets.zero
  });

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {

  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    var border = OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(2.5.vmin)
    );

    return Padding(
      padding: widget.padding,
      child: TextFormField(
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        maxLines: widget.maxLines,
        decoration: InputDecoration(
          focusedBorder: border,
          errorBorder: border.copyWith(
            borderSide: const BorderSide(
                color: AppColors.red,
                width: 1
            ),
          ),
          border: border,
          errorMaxLines: 2,
          hintText: widget.hint,
          prefixIcon: widget.icon,
          isDense: true,
          filled: true,
          fillColor: AppColors.lightGrey,
          suffixIcon: Visibility(
            visible: widget.isPass,
            child: IconButton(
              icon: Icon(
                  isHidden ? CupertinoIcons.eye_slash
                      : CupertinoIcons.eye,color: AppColors.grey,
              ),
              onPressed: (){
                setState(() {
                  isHidden = !isHidden;
                });
              },
            ),
          ),
        ),
        obscureText: widget.isPass && isHidden,
        validator: widget.validator,
      ),
    );
  }
}
