import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/Leave_screen/my_leave.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_details_customer_list.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_screen.dart';
import 'package:product_delivery_app/Screens/TourScreen/tour_expense.dart';
import 'package:product_delivery_app/Screens/attendance/attendance.dart';
import 'package:product_delivery_app/Screens/home_screen/home_screen.dart';
import 'package:product_delivery_app/Screens/mis/mis_detail.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/getAttendeceDetails.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/product_widgets.dart';
import 'package:product_delivery_app/widgets/super_variables.dart';

class HomeDetails extends StatefulWidget {
  const HomeDetails({Key? key}) : super(key: key);

  @override
  State<HomeDetails> createState() => _HomeDetailsState();
}

class _HomeDetailsState extends State<HomeDetails> {

  GetAttendeceDetails getAttendeceDetails=GetAttendeceDetails();


  bool isLoading=true;
  bool checkinStatus=false;


@override
  void initState() {
  getStatus();

    super.initState();
  }


  getStatus() async {
    checkinStatus = await getcheckInStatus() ?? false;
    setState(() {


    });

    getAttendence();
}






  Future<void> getAttendence() async {

    setState(() {
      isLoading=false;
    });
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getAttendeceStatus,
      header: getHeaderWithToken(await getToken()),

    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {


      getAttendeceDetails = GetAttendeceDetails.fromJson(response);




      checkIn ? null :getAttendeceDetails.data !=[] &&getAttendeceDetails.data !=null ?print('c'):showAlertDialog();

    }else{

      if(response['message']=='Please First Check In !') {
        checkIn? '' : await showAlertDialog();
        print(response['message']);
      }
    }
    print(response);


    setState(() {
      isLoading=true;
    });



  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: isLoading? SingleChildScrollView(
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40, right: 10),
              child: InkWell(
                  onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(page: 2),));
                  },
                  child: Container(width: 44, height: 46, decoration: const BoxDecoration(shape: BoxShape.circle, image: DecorationImage(image: AssetImage(ImagesConstrains.profile))))),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 150),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(48), topLeft: Radius.circular(48)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [


                    Padding(
                      padding: const EdgeInsets.only(top: 100.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [



                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OrderScreen(),
                                      ));
                                },
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                      color: ColorConstraint.homeCard,
                                      borderRadius: BorderRadius.all(Radius.circular(21)),
                                      border: Border.all(
                                        color: ColorConstraint.primaryblack,
                                      )),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(ImagesConstrains.homeCartIcon),
                                        height: 65,
                                        width: 65,
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      AppText(txtAlign: TextAlign.center,text: StringConstrains.orderText, size: 15, fontWeight: FontWeight.bold),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 25,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OrderDetailByCustomerList(),
                                      ));
                                },
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                      color: ColorConstraint.homeCard,
                                      borderRadius: BorderRadius.all(Radius.circular(21)),
                                      border: Border.all(
                                        color: ColorConstraint.primaryblack,
                                      )),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(ImagesConstrains.customerOrder),
                                        height: 65,
                                        width: 65,
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      AppText(txtAlign: TextAlign.center,text: StringConstrains.customerOrderText, size: 15, fontWeight: FontWeight.bold),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => TourExpense(),
                                      ));
                                },
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: ColorConstraint.homeCard,
                                    borderRadius: BorderRadius.all(Radius.circular(21)),
                                    border: Border.all(
                                      color: ColorConstraint.primaryblack,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(ImagesConstrains.tourHome),
                                        height: 65,
                                        width: 65,
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      AppText(txtAlign: TextAlign.center,text: StringConstrains.tourText, size: 15, fontWeight: FontWeight.bold),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 25,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Myleave(),
                                      ));
                                },
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                      color: ColorConstraint.homeCard,
                                      borderRadius: BorderRadius.all(Radius.circular(21)),
                                      border: Border.all(
                                        color: ColorConstraint.primaryblack,
                                      )),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(ImagesConstrains.leaveHome),
                                        height: 65,
                                        width: 65,
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      AppText(txtAlign: TextAlign.center,text: StringConstrains.leaveText, size: 15, fontWeight: FontWeight.bold),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () async {
                                 await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AttendanceScreen(),
                                      ));

                                await getStatus();

                                },
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                      color: ColorConstraint.homeCard,
                                      border: Border.all(
                                        color: ColorConstraint.primaryblack,
                                      ),
                                      borderRadius: const BorderRadius.all(Radius.circular(21))),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Image(
                                        image: AssetImage(ImagesConstrains.attendance),
                                        height: 65,
                                        width: 65,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),

                                      AppText(txtAlign: TextAlign.center,text: "Attendance", size: 15, fontWeight: FontWeight.bold),
                                      getAttendeceDetails.data !=[] &&getAttendeceDetails.data !=null&& checkinStatus ?   Column(
                                        children: [
                                          AppText(text: 'Checkin time',txtColor: ColorConstraint.primaryblack,size: 14),
                                          AppText(text: '${getAttendeceDetails.data?.workIn ??''}',txtColor: ColorConstraint.primaryblack,size: 14),
                                        ],
                                      ):const SizedBox(),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(
                                width: 25,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MisDetail(),
                                      ));
                                },
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                      color: ColorConstraint.homeCard,
                                      border: Border.all(
                                        color: ColorConstraint.primaryblack,
                                      ),
                                      borderRadius: BorderRadius.all(Radius.circular(21))),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(ImagesConstrains.attendance),
                                        height: 65,
                                        width: 65,
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),

                                      AppText(txtAlign: TextAlign.center,text: "MIS", size: 15, fontWeight: FontWeight.bold),

                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 40,
                          ),



                          const SizedBox(height: 150,),

                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(top: 60, right: 130, left: 130, child: logoContainer(178, 144)),
          ],
        ),
      ):circularProgressLoader(),
    );
  }


  showAlertDialog() {


    Widget okButton = TextButton(
      child: const Text("Check In",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {
        setState(() {
          checkIn=true;
        });
        Navigator.pop(context);
      await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AttendanceScreen(),
            ));




      },
    );
    Widget cancelButton = TextButton(
      child: Text("No",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () {
        setState(() {
          checkIn=true;
        });

        Navigator.pop(context);
      },
    );


    AlertDialog alert = AlertDialog(
      backgroundColor: ColorConstraint.appSecondaryColor,
      title: const Text("Check In"),
      content: const Text("You are not check in, Do you want to check in"),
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


}
