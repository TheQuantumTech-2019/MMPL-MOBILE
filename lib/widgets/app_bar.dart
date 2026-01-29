import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';

Widget CustomAppBar(String title, context, {bool? image=true}) {
  return Padding(
    padding: const EdgeInsets.only(
      top: 7.0,
      left: 0,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
     image==true ?  IconButton(
          icon: Icon(Icons.arrow_back_outlined, size: 36),
          onPressed: () {
            Navigator.pop(context);
          },
        ):SizedBox(width: 20,),
        Spacer(flex: 1,),
        AppText(
          text: title,
          size: 20,
          fontFamily: 'Poppins-Bold',
        ),



        Spacer(flex: 3,),
      ],
    ),
  );
}

Widget CustomAppBar2(String title, context, {bool? image=true}) {
  return Padding(
    padding: const EdgeInsets.only(
      top: 7.0,
      left: 0,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        image==true ?  IconButton(
          icon: Icon(Icons.arrow_back_outlined, size: 36),
          onPressed: () {
            Navigator.pop(context);
          },
        ):SizedBox(width: 20,),
        Spacer(flex: 2,),
        AppText(
          text: title,
          size: 20,
          fontFamily: 'Poppins-Bold',
        ),



        Spacer(flex: 3,),
      ],
    ),
  );
}

Widget CustomAppBarContainer(String title, context, Function onTap,Color containerColor,String image) {
  return Padding(
    padding: const EdgeInsets.only(
      top: 15.0,
      left: 20,
      right: 20,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back_outlined, size: 36),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        Spacer(),
        AppText(
          text: title,
          size: 20,
          fontFamily: 'Poppins-Bold',
        ),
       Spacer(),
        InkWell(
          onTap: () {
            onTap();
          },
          child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(color: containerColor, shape: BoxShape.circle),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage(image),
                    width: 20,
                    height: 20,
                  ),
                ],
              )),
        ),
      ],
    ),
  );
}


Widget CustomAppBarForMyCart(String title, context, Function onTap,) {
  return Padding(
    padding: const EdgeInsets.only(
      top: 7.0,

      right: 20,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back_outlined, size: 36),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        Spacer(),
        Spacer(),
        AppText(
          text: title,
          size: 20,
          fontFamily: 'Poppins-Bold',
        ),
       Spacer(),

        SizedBox(
          width: 90,
          height: 35,
          child: AppButton(
              text: 'Clear Cart',
              size: 16,
              redius: BorderRadius.circular(30),
              txtColor: ColorConstraint.primaryblack,
              buttonColor: ColorConstraint.btnColor,
              border: Border.all(color: ColorConstraint.appPrimaryColor),
              onTap: () {
                onTap();
              }),
        ),
       /* InkWell(
          onTap: () {

          },
          child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                ],
              )),)*/

      ],
    ),
  );
}
