import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_details.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_details_customer_list.dart';
import 'package:product_delivery_app/Screens/auth_screen/login_screen.dart';
import 'package:product_delivery_app/Screens/cart_view/OrderListDeatils.dart';
import 'package:product_delivery_app/Screens/profile/update_password.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/get_total_order_model.dart';
import 'package:product_delivery_app/model/profile_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class Myprofile extends StatefulWidget {
  const Myprofile({super.key});

  @override
  State<Myprofile> createState() => _MyprofileState();
}

class _MyprofileState extends State<Myprofile> {

  ProfileModel profileModel=ProfileModel();
  GetTotalOrderModel getTotalOrderModel=GetTotalOrderModel();

bool isLoading=true;


    @override
  void initState() {

      getProfileDetatails();

    // TODO: implement initState
    super.initState();
  }


  Future<void> getProfileDetatails() async {
    isLoading = false;
    setState(() {});
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getProfile,
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      profileModel = ProfileModel.fromJson(response);

      setState(() {});
    }
    print(response);

getOrderDetails();
    setState(() {});
  }



  Future<void> getOrderDetails() async {

    setState(() {});
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getTotalOrder,
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      getTotalOrderModel = GetTotalOrderModel.fromJson(response);

      setState(() {});
    }
    print(response);

    isLoading = true;
    setState(() {});
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: isLoading?Column(
        children: [
          SizedBox(height: 50),
          Expanded(
            child: Container(
              decoration: BoxDecoration(color: ColorConstraint.appSecondaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
              child: Column(
                children: [
                 // CustomAppBar("MY PROFILE", context,image: false),
                    SizedBox(height: 7,),
                  AppText(text: StringConstrains.mYPROFILE,size: 20,fontFamily: 'Poppins-Bold',),

                  Padding(
                    padding: const EdgeInsets.only(left: 35.0,top: 20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 80,
                              width: 80,
                              decoration: BoxDecoration(shape: BoxShape.circle, image: DecorationImage(image: AssetImage(ImagesConstrains.profile), fit: BoxFit.fill)),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            AppText(
                              text: profileModel.data?.name??'',
                              fontFamily: 'Poppins-Bold',
                              size: 20,
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 40, top: 20),
                          child: profileModel.data!.mobile!="" && profileModel.data!.mobile !=null  ? Row(
                            children: [
                              Image(height: 20, width: 20, image: AssetImage("assets/icons/phone.png")),
                              SizedBox(
                                width: 20,
                              ),
                              AppText(
                                text: '${profileModel.data!.mobile??''}',
                                size: 15,
                                fontFamily: 'Poppins-Regular',
                                txtColor: ColorConstraint.black76,
                              )
                            ],
                          ):SizedBox(),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 40, top: 20),
                          child: profileModel.data!.email !='' && profileModel.data!.email !=null ? Row(
                            children: [
                              Image(height: 20, width: 20, image: AssetImage("assets/icons/email.png")),
                              SizedBox(
                                width: 20,
                              ),
                              AppText(
                                text: profileModel.data!.email??'',
                                size: 15,
                                fontFamily: 'Poppins-Regular',
                                txtColor: ColorConstraint.black76,
                              )
                            ],
                          ):SizedBox(),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Divider(thickness: 2),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UpdatePassword(),
                          ));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40, top: 20),
                      child: Row(
                        children: [
                          Image(height: 20, width: 20, image: AssetImage("assets/icons/changepass.png")),
                          SizedBox(
                            width: 10,
                          ),
                          AppText(
                            text: "Update Password",
                            size: 15,
                            fontFamily: 'Poppins-Medium',
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(

                  onTap: (){
                   /* Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderDetails(),
                        ));*/
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderDetailByCustomerList(),
                        ));
                  },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40, top: 20),
                      child: Row(
                        children: [
                          Image(height: 20, width: 20, image: AssetImage("assets/icons/orderDetails.png")),
                          SizedBox(
                            width: 10,
                          ),
                          AppText(
                            text: "Order History",
                            size: 15,
                            fontFamily: 'Poppins-Medium',
                          )
                        ],
                      ),
                    ),
                  ),



                  InkWell(

                  onTap: (){
                    _launchURL('https://projectdemosite.com/termCondition');
                  },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 38, top: 20),
                      child: Row(

                        children: [
                          Image(height: 28, width: 28, image: AssetImage("assets/icons/termAndCondition.png")),
                          SizedBox(
                            width: 10,
                          ),
                          AppText(
                            text: "Term & Condition",
                            size: 15,
                            fontFamily: 'Poppins-Medium',
                          )
                        ],
                      ),
                    ),
                  ),


                  InkWell(

                    onTap: (){
                      _launchURL('https://projectdemosite.com/getPrivecyPolice');
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40, top: 20),
                      child: Row(
                        children: [
                          Image(height: 20, width: 20, image: AssetImage("assets/icons/privacyPolicy.png")),
                          SizedBox(
                            width: 10,
                          ),
                          AppText(
                            text: "Privacy Policy",
                            size: 15,
                            fontFamily: 'Poppins-Medium',
                          )
                        ],
                      ),
                    ),
                  ),


                  Padding(
                    padding: const EdgeInsets.only(left: 40, top: 20,bottom: 20),
                    child: Row(
                      children: [
                        Image(height: 20, width: 20, image: AssetImage("assets/icons/logOut.png")),
                        SizedBox(
                          width: 10,
                        ),
                        InkWell(
                          onTap: (){
                            showAlertDialog(context);
                          },
                          child: AppText(
                            text: "Logout",
                            size: 15,
                            fontFamily: 'Poppins-Medium',
                          ),
                        )
                      ],
                    ),
                  ),


                  Container(
                    width: double.infinity,
                    height: 18,
                    color: ColorConstraint.homeCard,
                    child: Center(child: AppText(text: 'Total Order',size: 12,fontFamily: 'Poppins-Medium'),),
                  ),



                  Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30.0,vertical: 15),
                          child: Row(
                            children: [
                              AppText(text: 'DATE',fontFamily: 'Poppins-Medium',size: 12),
                              Spacer(),
                              AppText(text: 'TOTAL ORDER',fontFamily: 'Poppins-Medium',size: 12),

                            ],
                          ),

                        ),


                      Expanded(
                        child: ListView.builder(
                          itemCount: getTotalOrderModel.data !=[]?getTotalOrderModel.data!.length:0,
                          itemBuilder: (context, index) {
                          return    Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 30,right: 60),
                                child: Row(children: [
                                  AppText(text: '${getTotalOrderModel.data![index].date??''}',size: 12,),
                                  Spacer(),
                                  AppText(text: '${getTotalOrderModel.data![index].count ?? ' '}',size: 12,),
                                ],),
                              ),
                              Divider(thickness: 2),
                            ],
                          );
                        },),
                      ),




                        SizedBox(height: 80,),

                      ],
                    ),
                  ),






                ],
              ),
            ),
          ),
        ],
      ):circularProgressLoader(),
    );
  }


  showAlertDialog(BuildContext context) {

    Widget okButton = TextButton(
      child: const Text("Yes",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {

         SharedPreferences preferences= await SharedPreferences.getInstance();
          preferences.clear();
         Navigator.of(context).pushAndRemoveUntil(
             MaterialPageRoute(
               builder: (context) => LoginScreen(),
             ),
                 (Route<dynamic> route) => false);


      },
    );
    Widget cancelButton = TextButton(
      child: Text("No",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () {
        Navigator.pop(context);
      },
    );


    AlertDialog alert = AlertDialog(
      backgroundColor: ColorConstraint.appSecondaryColor,
      title: Text("Logout"),
      content: Text("Are you sure, do you want to logout?"),
      actions: [
        okButton,
        cancelButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }




/*
  _ldaunchURL(String urlLaunch) async {
    Uri uri = Uri.parse();
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.inAppWebView);
    } else {
      // can't launch url
    }
  }*/


  Future<void> _launchURL(String urlLaunch) async {

    Uri uri = Uri.parse(urlLaunch);

    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }


}
