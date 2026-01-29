import 'package:flutter/cupertino.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';

Widget logoContainer(double hi,double wi){
  return  Container(
    height: hi,
    width: wi,
    //color: Colors.black,
    decoration:BoxDecoration(image: DecorationImage(image: AssetImage(ImagesConstrains.logo))) ,
  );
}