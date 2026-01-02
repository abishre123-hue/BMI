import 'package:flutter/material.dart';

class AgeButton extends StatelessWidget {
  const AgeButton({required this.onTap, required this.child, super.key});
  final void Function()? onTap;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onTap,
      // onPressed: () {
      //   count++;
      //   setState(() {});
      // },
      elevation: 5,
      fillColor: Colors.white,
      shape: CircleBorder(),
      constraints: BoxConstraints(minHeight: 40, minWidth: 40),
      child: child,
    );
  }
}
