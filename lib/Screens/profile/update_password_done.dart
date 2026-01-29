import 'dart:async';

import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/home_screen/home_screen.dart';
import 'package:product_delivery_app/Screens/profile/user_profile.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/widgets/app_text.dart';

class UpdatePasswordDone extends StatefulWidget {
  const UpdatePasswordDone({super.key});

  @override
  State<UpdatePasswordDone> createState() => _UpdatePasswordDoneState();
}

class _UpdatePasswordDoneState extends State<UpdatePasswordDone> {



  @override
  void initState() {

    Timer(const Duration(seconds: 2), () async {

      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) =>  HomeScreen(page: 2)), (route) => false);


    });

    // TODO: implement initState
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {

        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) =>  HomeScreen(page: 2)), (route) => false);
        return true;
      },
      child: Scaffold(
        backgroundColor: ColorConstraint.appPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.only(top: 70),
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(color: ColorConstraint.btnColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: IconButton(
                    icon: Icon(Icons.arrow_back_outlined, size: 36),
                    onPressed: () {


                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) =>  HomeScreen(page: 2)), (route) => false);


                    },
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                        child: AppText(text: StringConstrains.yourPasswordUPDATED, size: 32, fontFamily: 'Poppins-Bold', txtAlign: TextAlign.center),
                      ),

                      Container(
                        height: 72,
                        width: 72,
                        decoration: BoxDecoration(color: ColorConstraint.appPrimaryColor, shape: BoxShape.circle),
                        child: Icon(
                          Icons.check,
                          size: 45,
                          color: Colors.white,
                        ),
                      ),

                    ],
                  ),
                ),

                SizedBox(height: 50,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
