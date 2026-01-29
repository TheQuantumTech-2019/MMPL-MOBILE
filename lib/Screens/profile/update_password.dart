import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/profile/update_password_done.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class UpdatePassword extends StatefulWidget {
  const UpdatePassword({Key? key}) : super(key: key);

  @override
  State<UpdatePassword> createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {
  TextEditingController currentPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  bool isObscurePass = true;
  bool isObscureNewPass = true;
  bool isObscureConfirmPass = true;

  bool isAdd = true;

  Future<void> updatePassword() async {
    setState(() {
      isAdd = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.updatePassword,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'current_password': currentPassword.text,
        'password': newPassword.text,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print(response);
      // displayToast(response['message']);
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const UpdatePasswordDone(),
          ));
      setState(() {});
    } else {
      displayToast(response['message']);
    }

    print(response);
    setState(() {
      isAdd = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 50
            ),
            Container(
              decoration: const BoxDecoration(color: ColorConstraint.appSecondaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
              child: Column(
                children: [

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      children: [

                        CustomAppBar('CHANGE PASSWORD', context),


                        TextField(
                          obscureText: isObscurePass,
                          controller: currentPassword,
                          decoration: InputDecoration(
                              focusColor: Colors.grey,
                              labelStyle: const TextStyle(color: ColorConstraint.rsIcon),
                              labelText: StringConstrains.currentPass,
                              suffixIcon: InkWell(
                                  onTap: () {
                                    print('object');
                                    setState(() {
                                      isObscurePass = !isObscurePass;
                                    });
                                  },
                                  child: isObscurePass != true
                                      ? const Icon(
                                          Icons.visibility,
                                          size: 20,
                                          color: ColorConstraint.black76,
                                        )
                                      : const Icon(
                                          Icons.visibility_off,
                                          size: 20,
                                          color: ColorConstraint.black76,
                                        )),
                              suffixIconColor: Colors.black),
                        ),
                        const SizedBox(
                          height: 20
                        ),
                        TextField(
                          obscureText: isObscureNewPass,
                          controller: newPassword,
                          decoration: InputDecoration(
                              focusColor: Colors.grey,
                              labelStyle: const TextStyle(color: ColorConstraint.rsIcon),
                              labelText: StringConstrains.newPass,
                              suffixIcon: InkWell(
                                  onTap: () {
                                    print('object');
                                    setState(() {
                                      isObscureNewPass = !isObscureNewPass;
                                    });
                                  },
                                  child: isObscureNewPass != true
                                      ? const Icon(
                                          Icons.visibility,
                                          size: 20,
                                          color: ColorConstraint.black76,
                                        )
                                      : const Icon(
                                          Icons.visibility_off,
                                          size: 20,
                                          color: ColorConstraint.black76,
                                        )),
                              suffixIconColor: Colors.black),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        TextField(
                          obscureText: isObscureConfirmPass,
                          controller: confirmPassword,
                          decoration: InputDecoration(
                              focusColor: Colors.grey,
                              labelStyle: const TextStyle(color: ColorConstraint.rsIcon),
                              labelText: StringConstrains.confirmPassword,
                              suffixIcon: InkWell(
                                  onTap: () {
                                    print('object');
                                    setState(() {
                                      isObscureConfirmPass = !isObscureConfirmPass;
                                    });
                                  },
                                  child: isObscureConfirmPass != true
                                      ? const Icon(
                                          Icons.visibility,
                                          size: 20,
                                          color: ColorConstraint.black76
                                        )
                                      : const Icon(
                                          Icons.visibility_off,
                                          size: 20,
                                          color: ColorConstraint.black76
                                        )),
                              suffixIconColor: Colors.black),
                        )
                      ]
                    )
                  ),
                  isAdd
                      ? Padding(
                          padding: const EdgeInsets.only(right: 40, top: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              AppButton(
                                height: 30,
                                width: 90,
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                txtColor: ColorConstraint.primaryblack,
                                size: 15,
                                text: 'Cancel',
                                fontFamily: 'Poppins-Medium',
                                border: Border.all(color: ColorConstraint.appPrimaryColor),
                              ),
                              const SizedBox(width: 10),
                              AppButton(
                                width: 90,
                                height: 30,
                                onTap: () {
                                  if (currentPassword.text == '') {
                                    displayToast(StringConstrains.pleaseEnter + StringConstrains.newpass);
                                  } else if (newPassword.text == '') {
                                    displayToast(StringConstrains.pleaseEnter + StringConstrains.newpass);
                                  } else if (confirmPassword.text == '') {
                                    displayToast(StringConstrains.pleaseEnter + StringConstrains.confirmPassword);
                                  } else {
                                    if (confirmPassword.text == newPassword.text) {
                                      updatePassword();
                                    } else {
                                      displayToast(StringConstrains.confirmPassNotMatch);
                                    }
                                  }
                                },
                                text: 'Ok',
                                fontFamily: 'Poppins-Medium',
                                size: 15,
                                // border: Border.all(),
                                buttonColor: ColorConstraint.appPrimaryColor,
                              )
                            ]
                          )
                        )
                      : Row( mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(height: 20,width: 20,child: const CircularProgressIndicator(color: ColorConstraint.black76,strokeWidth: 3,)),
                          const SizedBox(width: 90),
                        ],
                      ),
                  const SizedBox(height: 432),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
