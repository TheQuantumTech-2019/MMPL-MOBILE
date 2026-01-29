import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';


class AppText extends StatelessWidget {
  final String text;
  Color? txtColor;
  double? size;
  FontWeight? fontWeight;
  TextAlign? txtAlign;
  int? maxLine;
  TextOverflow? overflow;
  String? fontFamily;
  TextDecoration? textunderline;

  AppText({Key? key, required this.text, this.txtColor,this.textunderline, this.size, this.fontWeight, this.txtAlign, this.maxLine, this.fontFamily, this.overflow}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLine,
      style: TextStyle(decoration: textunderline ?? TextDecoration.none ,decorationThickness: 1 ,  fontFamily: fontFamily ?? "Poppins-Regular", color: txtColor ?? ColorConstraint.primaryblack, fontSize: size ?? 8, fontWeight: fontWeight ?? FontWeight.normal, overflow: overflow),
      textAlign: txtAlign,
    );
  }
}



