import 'package:event/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DefaultTextFromFiled extends StatefulWidget {
  String hintText;
  TextEditingController? controller;
  void Function(String)? onChange;
  String? preFixIconImageName;
  String? Function(String?)? validator;
  bool isPassword;

  DefaultTextFromFiled({
    required this.hintText,
    this.controller,
    this.onChange,
    this.preFixIconImageName,
    this.validator,
    this.isPassword = false,
  });

  @override
  State<DefaultTextFromFiled> createState() => _DefaultTextFromFiledState();
}

class _DefaultTextFromFiledState extends State<DefaultTextFromFiled> {
  late bool isObscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      onChanged: widget.onChange,
      style: Theme.of(context).textTheme.titleMedium,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: widget.preFixIconImageName == null
            ? null
            : SvgPicture.asset(
                "assets/icons/${widget.preFixIconImageName}.svg",
                height: 24,
                width: 24,
                fit: BoxFit.scaleDown,
              ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  isObscure = !isObscure;
                  setState(() {});
                },
                icon: Icon(
                  isObscure ? Icons.visibility_outlined : Icons.visibility_off,
                  color: AppTheme.gray,
                ),
              )
            : null,
      ),
      validator: widget.validator,
      obscureText: isObscure, //make the pass .....
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
    );
  }
}
