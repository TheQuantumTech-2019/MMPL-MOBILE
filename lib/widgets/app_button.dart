import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';


class AppButton extends StatelessWidget {
  final String text;
  Color? txtColor;
  Color? buttonColor;
  BorderRadius? redius;
  double? size;
  IconData? icon;
  FontWeight? fontWeight;
  Border? border;
  Color?borderColor;
  Function? onTap;
  double? width;
  double? height;

  String? fontFamily;
  AppButton({Key? key, required this.text,this.width,this.height, this.onTap,this.txtColor, this.size, this.fontWeight,this.fontFamily,this.redius,this.buttonColor,this.icon,this.border,this.borderColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: (){onTap!();},
      child: Container(
        height: height??50,
        width: width ?? double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(borderRadius: redius ?? BorderRadius.circular(10),color: buttonColor ?? ColorConstraint.btnColor,border: border,),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if(icon !=null) Icon(icon),
          //  SizedBox(width: 10,),
            Text(text,
                style: TextStyle(fontFamily: fontFamily??"",color: txtColor ?? Colors.white, fontSize: size ?? 18, fontWeight: fontWeight ?? FontWeight.normal,)),
          ],
        ),
      ),
    ); //getternsleted(context,key)
  }
}



