import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:ui';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/TourScreen/add_tour.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/tour_expense_list_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class TourExpense extends StatefulWidget {
  const TourExpense({Key? key}) : super(key: key);

  @override
  State<TourExpense> createState() => _TourExpenseState();
}

class _TourExpenseState extends State<TourExpense> {
  bool isLoading = true;
  bool isDownload = true;
  String downloandDate='';

  TourExpenseList tourExpenseList = TourExpenseList();
  ReceivePort _port = ReceivePort();
  @override
  void initState() {
    IsolateNameServer.registerPortWithName(_port.sendPort, 'downloader_send_port');
    _port.listen((dynamic data) {
      String id = data[0];
     // DownloadTaskStatus status = DownloadTaskStatus(data[1]);
      int progress = data[2];
      setState((){ });
    });


    FlutterDownloader.registerCallback(downloadCallback);


    getTourExpenseList();


    super.initState();
  }


  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    super.dispose();
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    final SendPort? send = IsolateNameServer.lookupPortByName('downloader_send_port');
    send?.send([id, status, progress]);
  }

  void downloadPdf(String path, String nameDate) async {
   // await FirebaseMessaging.instance.requestPermission(alert: true, announcement: false, badge: true, carPlay: false, criticalAlert: false, provisional: false, sound: true);


    var status = await Permission.storage.status;


    bool permissionStatus;
    final deviceInfo = await DeviceInfoPlugin().androidInfo;

    if (deviceInfo.version.sdkInt > 32) {
      permissionStatus = await Permission.photos.request().isGranted;
      download(path, 'TourExpense_$nameDate');
    } else {
      permissionStatus = await Permission.storage.request().isGranted;
      download(path, 'TourExpense_$nameDate');
    }


  }

  Future download(String url, String filename) async {

    Random random = new Random();
    int randomNumber = random.nextInt(100);

   // var savePath = '/storage/emulated/0/Download/$filename';



    final baseStorage=await getExternalStorageDirectory();

    final taskId = await FlutterDownloader.enqueue(
      url: url,
      headers: {}, // optional: header send with url (auth token etc)
      savedDir: baseStorage!.path,
      fileName: '${filename}${randomNumber}',
      saveInPublicStorage: true,

      showNotification: true, // show download progress in status bar (for Android)
      openFileFromNotification: true, // click on notification to open downloaded file (for Android)
    );

print('task id ${taskId}');


   /* var dio = Dio();
    dio.interceptors.add(LogInterceptor());
    try {
      var response = await dio.get(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
        ),
      );
      var file = File(savePath);
      var raf = file.openSync(mode: FileMode.write);

      raf.writeFromSync(response.data);
      await raf.close();

      displayToast('Tour Expense Pdf Download Successfully');
*/
   /* } catch (e) {
      debugPrint(e.toString());
    }*/
  }

  Future<void> getTourExpenseList() async {
    isLoading = false;
    setState(() {});
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getExpenseList,
      header: getHeaderWithToken(await getToken()),

    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      tourExpenseList = TourExpenseList.fromJson(response);

      setState(() {});
    }
    print(response);

    isLoading = true;
    setState(() {});
  }

  Future<void> requestNotificationPermissions() async {
    final PermissionStatus status = await Permission.notification.request();
  /*  if (status.isGranted) {
      // Notification permissions granted
    } else if (status.isDenied) {
      // Notification permissions denied
    } else if (status.isPermanentlyDenied) {
      // Notification permissions permanently denied, open app settings
      await openAppSettings();
    }*/
  }


  Future<void> getPdf(String date) async {
    isDownload=false;
    setState(() {});
   await requestNotificationPermissions();



    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.downloadTourPdf + date,
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      //    tourExpenseList=TourExpenseList.fromJson(response);


      downloadPdf(response['data'], date);
      print(' azsdfkjdkf ${response['data']}');
      setState(() {});
    } else {
      displayToast(response['message']);
    }
    print(response);

    isDownload=true;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: isLoading
            ? Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomAppBarContainer(StringConstrains.tourExpenseList, context, () async {
                      await  Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Tour(),
                            ));
                       await getTourExpenseList();
                      }, ColorConstraint.appPrimaryColor, ImagesConstrains.plusWhite),
                      SizedBox(
                        height: 8,
                      ),
                      tourExpenseList.data !=null?   ListView.builder(
                        padding: EdgeInsets.all(0),
                        itemCount: tourExpenseList.data?.length??0,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 24,
                                color: ColorConstraint.appPrimaryColor,
                                child: Center(
                                    child: AppText(
                                  text: dMMMMyyy(tourExpenseList.data![index].date ?? ''),
                                  size: 10,
                                  fontFamily: 'Poppins-Bold',
                                  txtColor: ColorConstraint.primarywhite,
                                )),
                              ),
                              for (int i = 0; i < tourExpenseList.data![index].expense!.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(top: 14, bottom: 14, right: 8, left: 8),
                                  child: Container(
                                    //  height: 120,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        color: ColorConstraint.listCardColor,
                                        borderRadius: BorderRadius.all(Radius.circular(25)),
                                        boxShadow: [BoxShadow(blurRadius: 2, offset: Offset(0, 2), color: ColorConstraint.black38)]),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 30, right: 20),
                                            child: Container(
                                              height: 71,
                                              width: 50,
                                              decoration: BoxDecoration(
                                                  image: DecorationImage(image: NetworkImage(tourExpenseList.data![index].expense![i].invoiceImage ?? ImagesConstrains.pdfIcon), fit: BoxFit.fill)),
                                            ),
                                          ),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              AppText(
                                                text: tourExpenseList.data![index].expense![i].title ?? '',
                                                size: 15,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Poppins-Regular',
                                              ),
                                              AppText(
                                                text: '\$${tourExpenseList.data![index].expense![i].amount ?? ''}',
                                                fontFamily: 'Poppins-Bold',
                                                size: 13,
                                                txtColor: ColorConstraint.black54,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              Padding(
                                padding: const EdgeInsets.only(left: 45, right: 32),
                                child: Row(
                                  children: [
                                    AppText(
                                      text: StringConstrains.generateInvoice,
                                      size: 10,
                                      fontFamily: 'Poppins-Bold',
                                    ),
                                    Spacer(),
                                    !isDownload &&downloandDate==tourExpenseList.data?[index].date ?  SizedBox( height: 20,width: 20, child: CircularProgressIndicator(color: ColorConstraint.black76,strokeWidth: 03,)):InkWell(
                                        onTap: () async {
                                          //   var status = await Permission.storage.status;

                                          /*  var status = await Permission.manageExternalStorage.request();
                                        print(status);
                                          if (status.isGranted) {
                                          print('object');
                                          } else if (status.isPermanentlyDenied || status.isRestricted) {
                                            openAppSettings();
                                          }*/

                                          downloandDate=tourExpenseList.data?[index].date ??'';

                                          setState(() {

                                          });



                                          getPdf(tourExpenseList.data?[index].date ?? '');


                                        },
                                        child:Image(image: AssetImage(ImagesConstrains.downloadIcon), width: 30)),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          );
                        },
                      ):Padding(
                        padding: const EdgeInsets.only(top: 208.0),
                        child: AppText(text: "Data Not Found",size: 16,),
                      ),


                    ],
                  ),
                ),
              )
            : circularProgressLoader(),
      ),
    );
  }
}
