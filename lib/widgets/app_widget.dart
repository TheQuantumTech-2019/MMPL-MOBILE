
import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';

Widget circularProgressLoader(){
  return   const Center(
    child: CircularProgressIndicator(
      color: ColorConstraint.appSecondaryColor,
    ),
  );
}