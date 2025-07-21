import 'package:flutter/material.dart';

class DefaultElevatedButtom extends StatelessWidget {
  String label;
  VoidCallback onPressed;
  DefaultElevatedButtom({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(MediaQuery.sizeOf(context).width, 56),
      ),
      child: Text(label, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
