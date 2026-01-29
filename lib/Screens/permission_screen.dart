import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorConstraint.appPrimaryColor,
      body:Padding(
        padding: const EdgeInsets.only(top: 50.0),
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: const BoxDecoration(color: ColorConstraint.appSecondaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(height:120 ,decoration: BoxDecoration(image: DecorationImage(image: AssetImage(ImagesConstrains.locationPermission)))),

             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 20),
               child: AppText(text: "Please allow the location permission to continue the app",size: 20,txtAlign: TextAlign.center),
             ),


              Padding(
                padding: const EdgeInsets.all(50.0),
                child: AppButton(text: 'Allow Location Permission',buttonColor: ColorConstraint.appPrimaryColor,onTap: (){
                  Navigator.pop(context);
                }),
              ),

            ],
          ),
        ),
      )
    );
  }
}
