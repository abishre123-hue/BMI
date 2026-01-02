import 'package:bmi_app/constants/app_color.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({required this.buttonText, this.ontap, super.key});
  final String buttonText;
  final void Function()? ontap;
  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: ontap,
      elevation: 5,
      fillColor: AppColor.themecolor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      constraints: BoxConstraints(minHeight: 60, minWidth: double.infinity),
      child: Text(
        buttonText,
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}
