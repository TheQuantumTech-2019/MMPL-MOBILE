import 'dart:isolate';

import 'dart:ui';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/OrderItemList.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class OrderDetailsListData extends StatefulWidget {
  String customerId = '';

  OrderDetailsListData({Key? key, required this.customerId}) : super(key: key);

  @override
  State<OrderDetailsListData> createState() => _OrderDetailsListDataState();
}

class _OrderDetailsListDataState extends State<OrderDetailsListData> {
  PendingOrderItemList pendingOrderItemList = PendingOrderItemList();

  bool isLoading = true;
  double totalAmount = 0;

  bool isDownload = true;

  ReceivePort _port = ReceivePort();

  @override
  void initState() {
    IsolateNameServer.registerPortWithName(_port.sendPort, 'downloader_send_port');
    _port.listen((dynamic data) {
      // DownloadTaskStatus status = DownloadTaskStatus(data[1]);
      // int progress = data[2];
      setState(() {});
    });

    FlutterDownloader.registerCallback(downloadCallback);

    getOrder();
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    super.dispose();
  }

  Future<void> requestNotificationPermissions() async {
    final PermissionStatus status = await Permission.notification.request();
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    final SendPort? send = IsolateNameServer.lookupPortByName('downloader_send_port');
    send?.send([id, status, progress]);
  }

  void downloadPdf(String path) async {
    // var status = await Permission.storage.status;

    bool permissionStatus;
    final deviceInfo = await DeviceInfoPlugin().androidInfo;

    if (deviceInfo.version.sdkInt > 32) {
      permissionStatus = await Permission.photos.request().isGranted;
      download(path);
    } else {
      permissionStatus = await Permission.storage.request().isGranted;
      download(path);
    }
  }

  Future download(
    String url,
  ) async {
    //   Random random = new Random();
    //   int randomNumber = random.nextInt(100);

    // var savePath = '/storage/emulated/0/Download/$filename';

    final baseStorage = await getExternalStorageDirectory();

    final taskId = await FlutterDownloader.enqueue(
      url: url,
      headers: {},
      // optional: header send with url (auth token etc)
      savedDir: baseStorage!.path,
      //  fileName: '${filename}${randomNumber}',
      saveInPublicStorage: true,

      showNotification: true,
      // show download progress in status bar (for Android)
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

  Future<void> getPdf() async {
    isDownload = false;
    setState(() {});

    await requestNotificationPermissions();

    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.downloadOrderPdf + widget.customerId,
      header: getHeaderWithToken(await getToken()),
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      //    tourExpenseList=TourExpenseList.fromJson(response);

      downloadPdf(response['data']);
      print('${response['data']}');
      setState(() {});
    } else {
      displayToast(response['message']);
    }
    print(response);

    isDownload = true;
    setState(() {});
  }

  Future<void> getOrder() async {
    isLoading = false;

    setState(() {});
    try {
      var response = await NetworkService().getApiCall(context: context, url: '${ApiConstant.pendingOrderItemList}${widget.customerId}', header: getHeaderWithToken(await getToken()));
      print('vgfrgfvgv $response');

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        pendingOrderItemList = PendingOrderItemList.fromJson(response);

        if (pendingOrderItemList.data!.isNotEmpty)
          for (int i = 0; i < pendingOrderItemList.data!.length; i++) {
            totalAmount = totalAmount + double.parse(pendingOrderItemList.data![i].amount!.toString());
            print(totalAmount);
          }
        print(totalAmount);
        setState(() {});
      } else {
        displayToast(response['message']);
      }
      print(response);

      isLoading = true;
      setState(() {});
    } on Exception catch (e) {
      print(e);
      isLoading = true;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: isLoading
          ? Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Container(
                height: double.infinity,
                width: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: CustomAppBar2(StringConstrains.ORDERITEM, context),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    pendingOrderItemList.data!.isNotEmpty
                        ? Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.all(0),
                              itemCount: pendingOrderItemList.data?.length ?? 0,
                              physics: const AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                  child: InkWell(
                                    onTap: () {
                                      /* Navigator.push(context, MaterialPageRoute(builder: (context) => SingleProduct(),));*/
                                    },
                                    child: Container(
                                      //  height: 120,
                                      width: double.infinity,
                                      decoration: const BoxDecoration(color: ColorConstraint.listCardColor, borderRadius: BorderRadius.all(Radius.circular(20)), boxShadow: [BoxShadow(blurRadius: 2, offset: Offset(0, 2), color: ColorConstraint.black38)]),
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 16, right: 10, bottom: 0, top: 12),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(right: 8),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          AppText(
                                                            text: '${pendingOrderItemList.data?[index].productName}',
                                                            size: 18,
                                                            fontWeight: FontWeight.bold,
                                                            fontFamily: 'Poppins-Bold',
                                                          ),
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: [
                                                              AppText(
                                                                text: '${StringConstrains.pendingQuantity}-${pendingOrderItemList.data?[index].pendQty}',
                                                                size: 14,
                                                              ),
                                                              AppText(
                                                                text: '${StringConstrains.totalQuantity}-${pendingOrderItemList.data?[index].qty}',
                                                                size: 14,
                                                              ),
                                                            ],
                                                          ),
                                                          AppText(
                                                            text: '\$${pendingOrderItemList.data?[index].amount ?? ''}',
                                                            fontFamily: 'Poppins-Bold',
                                                            size: 16,
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.only(right: 10.0, bottom: 10),
                                                            child: AppText(
                                                              text: '${pendingOrderItemList.data![index].narration ?? ''}',
                                                              size: 14,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.only(top: 200.0),
                            child: AppText(
                              text: 'No order placed',
                              size: 20,
                            ),
                          ),
                    pendingOrderItemList.data!.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(right: 15),
                            child: Row(
                              children: [
                                const Spacer(),
                                AppText(
                                  text: StringConstrains.totalAmount,
                                  size: 15,
                                ),
                                AppText(text: '\$$totalAmount', size: 12, fontFamily: 'Poppins-Bold'),
                              ],
                            ),
                          )
                        : const SizedBox(),
                    pendingOrderItemList.data!.isNotEmpty
                        ? isDownload
                            ? Padding(
                                padding: const EdgeInsets.only(right: 15.0, bottom: 15, top: 10),
                                child: InkWell(
                                    onTap: () {
                                      getPdf();
                                    },
                                    child: const Image(image: AssetImage(ImagesConstrains.downloadIcon), height: 30, width: 30)),
                              )
                            : const Padding(
                                padding: EdgeInsets.only(right: 15.0, bottom: 15, top: 10),
                                child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: ColorConstraint.black76,
                                      strokeWidth: 03,
                                    )),
                              )
                        : const SizedBox(),
                  ],
                ),
              ),
            )
          : circularProgressLoader(),
    );
  }
}
