import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/getAttendeceDetails.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  GetAttendeceDetails getAttendeceDetails = GetAttendeceDetails();

  bool isLoading = true;
  bool permissionShow = false;
  bool buttonShow = true;
  bool attendanceDetails = true;
  bool serviceEnabled=false;

  var latitude = '';
  var longitude = '';
  var address = 'Getting Address..';
  late StreamSubscription<Position> streamSubscription;

  bool checkinStatus = false;

  @override
  void initState()  {

    checkStatus();


    super.initState();
  }


  checkStatus() async {
    checkinStatus ? null : await getSavePermission()?getLocation():null;

    getAttendence();
    // getLocation();
    // getAttendence();

  }


  getStatus() async {

    getAttendeceDetails.data !=null ? checkinStatus = await getcheckInStatus() ?? false:false;



    setState(() {});
  }

  getLocation() async {
    setState(() {

    });

    await permissionController();
    print('jhkghj');
    try {

      streamSubscription =  Geolocator.getPositionStream().listen((Position position) {

        latitude = '${position.latitude}';
        longitude = '${position.longitude}';
        print('current Latitude naya:::::${latitude}');

        print('current Longitude naya:::::${longitude}');

        getAddressFromLatLang(position);
      });

    }  catch (e) {
      print(e);
    }
  }

  Future<void> getAddressFromLatLang(Position position) async {





    List<Placemark> placemark = await placemarkFromCoordinates(position.latitude, position.longitude);
    Placemark place = placemark[0];
    address = '${place.street},${place.name}, ${place.locality}, ${place.postalCode}, ${place.country}';
    latitude = position.latitude.toString();
    longitude = position.longitude.toString();

    print('current Address naya:::::${address}');

    if (mounted) {
      var response = await NetworkService().postFormLocationDataApiCall(
        context: context,
        url: ApiConstant.addCurrentLocation,
        header: getHeaderWithToken(await getToken()),
        urlBody: {'latitude': latitude, 'longitude': longitude, 'address': address},
      );

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        print(response);

      } else {
        displayToast(response['message']);
      }

      print(response);

      postLocation();
    }
  }

  Future<void> postLocation() async {
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.addCurrentLocation,
      header: getHeaderWithToken(await getToken()),
      urlBody: {'latitude': latitude, 'longitude': longitude, 'address': address},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print('jjfhdgjh ${response}');

      setState(() {});
    } else {
      displayToast(response['message']);
    }

    print(response);
  }

  Future<void> getAttendence() async {
    await getSavePermission() ? '':permissionDialog(context);

    // await permissionController();

    isLoading = false;

    setState(() {});



    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getAttendeceStatus,
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      getAttendeceDetails = GetAttendeceDetails.fromJson(response);

      //   getAttendeceDetails.data !=[] &&getAttendeceDetails.data !=null ?getAttendeceDetails.data!.workOut !=null&&getAttendeceDetails.data!.workOut !=''? buttonShow=false:''  :'';

      setState(() {});
    }
    getStatus();
    print(response);

    isLoading = true;
    setState(() {});

    // await getSavePermission() ? getLocation():'';
  }

  Future<void> postCheckIn() async {
    setState(() {
      attendanceDetails = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.checkInAttendece,
      header: getHeaderWithToken(await getToken()),
      urlBody: {},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print(response);
      displayToast(response['message']);
      saveCheckInStatus(true);

      setState(() {

      });

      await getLocation();
      await getAttendence();

      setState(() {});
    } else {
      displayToast(response['message']);
    }

    print(response);
    setState(() {
      attendanceDetails = true;
    });
  }

  Future<void> postCheckOut() async {
    setState(() {
      attendanceDetails = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.checkOutAttendece,
      header: getHeaderWithToken(await getToken()),
      urlBody: {},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print(response);
      displayToast(response['message']);


      await saveCheckInStatus(false);
      await getAttendence();
      streamSubscription.cancel();
      setState(() {});
    } else {
      displayToast(response['message']);
    }

    print(response);
    setState(() {
      attendanceDetails = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: isLoading
          ? permissionShow? PermissionErrorScreen(): serviceEnabled ? Padding(
        padding: const EdgeInsets.only(top: 50.0),
        child: Container(
          decoration: BoxDecoration(color: ColorConstraint.appSecondaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Column(
              children: [
                RefreshIndicator(
                  onRefresh: () {
                    return Future.delayed(const Duration(seconds: 1), () {
                      getAttendence();
                      print('object');
                    });
                  },
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 15.0),
                          child: CustomAppBar2("Attendance", context),
                        ),
                        const SizedBox(
                          height: 50,
                        ),
                        getAttendeceDetails.data != [] && getAttendeceDetails.data != null
                            ? const Text(
                          "Check in Time",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        )
                            : const SizedBox(),
                        const SizedBox(
                          height: 15,
                        ),
                        Text(
                          getAttendeceDetails.data != [] && getAttendeceDetails.data != null ? getAttendeceDetails.data!.workIn ?? '' : '',
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Productive Time",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    getAttendeceDetails.data != [] && getAttendeceDetails.data != null ? getAttendeceDetails.data!.duration!.split('.').first : '00:00:00',
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Total Time",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    getAttendeceDetails.data != [] && getAttendeceDetails.data != null ? getAttendeceDetails.data!.duration!.split('.').first : '00:00:00',
                                    style: const TextStyle(fontSize: 18),
                                  ),

                                  //               Text("00:00:00",style: TextStyle(fontSize: 18),),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Spacer(),

                        const SizedBox(
                          height: 200,
                        ),
                        buttonShow
                            ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          child: AppButton(
                            onTap: () {
                              checkInOut(context, checkinStatus == false ? "Check in" : "Check out");
                            },
                            text: checkinStatus == false ? "Check in" : "Check out",
                            redius: const BorderRadius.all(Radius.circular(30)),
                            size: 20,
                            fontFamily: 'Poppins-Regular',
                            buttonColor: ColorConstraint.appPrimaryColor,
                          ),
                        )
                            : const SizedBox(),
                        //  Spacer(),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ):PermissionErrorScreen()
          : circularProgressLoader(),
    );
  }

  checkInOut(BuildContext context, String title) {
    Widget okButton = TextButton(
      child: Text(title, style: TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {
        //  getAttendeceDetails.data != [] &&getAttendeceDetails.data !=null  ? postCheckOut():postCheckIn();
        checkinStatus == false ? postCheckIn() : postCheckOut();

        Navigator.pop(context);
      },
    );
    Widget cancelButton = TextButton(
      child: const Text("Cancel", style: TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () {
        Navigator.pop(context);
      },
    );

    AlertDialog alert = AlertDialog(
      backgroundColor: ColorConstraint.appSecondaryColor,
      title: Text(title),
      content:  Text("Are you sure, do you want to $title?"),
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

  Future permissionController() async {


    LocationPermission permission;
    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {

        return Future.error('Location permissions are denied');
      }
      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        return Future.error('Location permissions are permanently denied, we cannot request permissions.');
      }
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return Future.error('Location services are disabled.');
      }



      //serviceEnabled = await Geolocator.isLocationServiceEnabled();
      setState(() {

      });

    }


  }



  permissionDialog(BuildContext context) {
    Widget okButton = TextButton(
      child: const Text('Continue', style: TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {
        Navigator.pop(context);

        permissionController();
        await savePermission(true);

        // await getLocation();



      },
    );
    Widget cancelButton = TextButton(
      child: const Text("Deny", style: TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () {
        permissionShow=true;
        Navigator.pop(context);
        setState(() {

        });
        // Navigator.pop(context);
      },
    );



    // show the dialog
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return   WillPopScope(
          onWillPop: () async {
            Navigator.pop(context);
            Navigator.pop(context);
            // Prevent dismissing by pressing the back button
            return false;
          },
          child: AlertDialog(

            backgroundColor: ColorConstraint.appSecondaryColor,

            content: const Text("MMPL app need the access to the user's location in background to track manoj group salesmen activities and daily visits of shops."),
            actions: [
              okButton,
              cancelButton,
            ],
          ),
        );
      },
    );
  }


  Widget PermissionErrorScreen(){
    return Padding(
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
              child: AppButton(text: 'Continue',buttonColor: ColorConstraint.appPrimaryColor,onTap: () async {

                setState(() {
                  permissionShow=false;
                });
                permissionController();
                await savePermission(true);



              }),
            ),

          ],
        ),
      ),
    );
  }


}
