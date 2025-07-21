import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DefaultTextFromFiled extends StatelessWidget {
  String hintText;
  TextEditingController? controller;
  void Function(String)? onChange;
  String? preFixIconImageName;
  DefaultTextFromFiled({
    required this.hintText,
    this.controller,
    this.onChange,
    this.preFixIconImageName,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChange,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: preFixIconImageName == null
            ? null
            : SvgPicture.asset(
                "assets/icons/$preFixIconImageName.svg",
                height: 24,
                width: 24,
                fit: BoxFit.scaleDown,
              ),
      ),
    );
  }
}
