import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/home_screen/home_screen.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/login_details_model.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_textfield.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';
import 'package:product_delivery_app/widgets/product_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userName = TextEditingController();
  TextEditingController password = TextEditingController();
  bool isLoading = true;
  bool isLoadingPage = true;
  bool showPass = true;

  LoginDetails loginDetails = LoginDetails();

  @override
  void initState() {
    checkLogin();
    super.initState();
  }

  Future<void> checkLogin() async {
    try {
      String token;
      token = await getToken();

      setState(() {
        isLoadingPage = false;
      });
      if (token != '') {
        if (mounted) {
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomeScreen()), (route) => false);
        }
      }
    } catch (e) {
      setState(() {
        isLoadingPage = false;
      });
    }
  }

  void postLogin() async {
    setState(() {
      isLoading = false;
    });

    var response = await NetworkService().formDataApiCall(
      context: context,
      url: ApiConstant.login,
      header: {"Content-Type": "multipart/form-data"},
      urlBody: {'user_id': userName.text, 'password': password.text},
    );
    print(response);

    print(response['status_code']);

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      loginDetails = LoginDetails.fromJson(response);

      saveToken(loginDetails.token.toString(), loginDetails.data?.id.toString() ?? '');
      displayToast(response['message'].toString());
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => HomeScreen(),
          ),
          (Route<dynamic> route) => false);
    } else {
      displayToast(response['message'].toString());
    }

    setState(() {
      isLoading = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoadingPage
          ? const Center(child: CircularProgressIndicator())
          : Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.3, 0.8],
                colors: [
                  ColorConstraint.primaryWhite,
                  ColorConstraint.primaryGreen,
                ],
              )),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      logoContainer(314, 202),
                      SizedBox(
                        height: 10,
                      ),
                      AppText(text: StringConstrains.welcome, size: 22, fontWeight: FontWeight.bold, txtColor: ColorConstraint.welcomeTextColor),
                      Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 15),
                        child: Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(image: AssetImage(ImagesConstrains.nextImage)),
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60),
                        child: AppTextField(labelText: StringConstrains.userName, height: 45, textEditingController: userName),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                        child: AppTextField(labelText: StringConstrains.password, height: 45, textEditingController: password,obscureText: showPass,suffix: !showPass?Icons.visibility:Icons.visibility_off,passShow: (){
                          showPass = !showPass;
                          setState(() {

                          });
                        }),
                      ),
                      SizedBox(
                        height: 50,
                      ),
                      isLoading
                          ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60),
                        child: AppButton(
                            text: StringConstrains.loginText,
                            redius: BorderRadius.circular(30),
                            txtColor: ColorConstraint.primaryblack,
                            buttonColor: ColorConstraint.btnColor,
                            onTap: () {
                              if (userName.text == '') {
                                displayToast('Please Enter User name');
                              } else {
                                if (password.text == '') {
                                  displayToast("Please Enter Your Password");
                                } else {
                                  isLoading ? postLogin() : null;
                                }
                              }

                              // Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                            }),
                      )
                          : CircularProgressIndicator(
                              color: ColorConstraint.black76,
                            ),

                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
