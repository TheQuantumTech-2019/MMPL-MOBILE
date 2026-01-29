
import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';



class AppTextField extends StatelessWidget {
  String? hintText;
  String? labelText;
  Function? onTap;
  TextInputType? keyboardType;
  TextEditingController? textEditingController;
  int? textLenght;
  bool? isReadOnly;
  bool? obscureText;
  Icon? icon;
  Icon? preIcon;
  double? height;
  IconData? suffix;
  Function? onchage;
  Function? passShow;
  bool? autofocus;
  String? errormsg;
  bool? checkdeley=true;


  AppTextField({
    Key? key,
    this.onTap,
    this.hintText,
    this.keyboardType,
    this.textEditingController,
    this.textLenght,
    this.isReadOnly,
    this.obscureText,
    this.height,
    this.icon,
    this.preIcon,
    this.suffix,
    this.autofocus,
    required this.labelText,
    this.errormsg,
    this.checkdeley,
    this.onchage,
    this.passShow

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: TextField(
        maxLength: textLenght,
        keyboardType: keyboardType,
        controller: textEditingController,
        readOnly: isReadOnly ?? false,
        obscureText: obscureText ?? false,
        decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: Colors.transparent,
            hintText: hintText,
            suffix: InkWell(onTap:(){ passShow!() ?? '';} ,child: Icon(suffix,size: 20,color: obscureText==true ?ColorConstraint.primaryblack : ColorConstraint.primaryblack, )),
            label: Text(labelText!),
            labelStyle: TextStyle(color: ColorConstraint.primaryblack, fontSize:14,),
            hintStyle: TextStyle(color: ColorConstraint.primarygrey, fontSize:14,),
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 2, color: ColorConstraint.borderColor),
              borderRadius: BorderRadius.circular(30),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 2, color: ColorConstraint.borderColor),
              borderRadius: BorderRadius.circular(30),
            )),
      ),
    );
  }
}
