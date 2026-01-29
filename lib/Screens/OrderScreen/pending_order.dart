import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_screen.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/get_pending_order_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';

class PendingOrder extends StatefulWidget {
  String customerId = '';

  PendingOrder({Key? key, required this.customerId}) : super(key: key);

  @override
  State<PendingOrder> createState() => _PendingOrderState();
}

class _PendingOrderState extends State<PendingOrder> {
  GetPendingOrderModel getPendingOrderModel = GetPendingOrderModel();
  bool isLoading = true;

  @override
  void initState() {
    getPendingOrder();
    super.initState();
  }

  Future<void> getPendingOrder() async {
    isLoading = false;
    setState(() {});
    var response = await NetworkService().getApiCall(
      context: context,
      url: '${ApiConstant.getPendingOrder}${widget.customerId}',
      header: getHeaderWithToken(await getToken()),

    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      getPendingOrderModel = GetPendingOrderModel.fromJson(response);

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
      body: isLoading
          ? Padding(
              padding: const EdgeInsets.only(top: 70),
              child: Container(
                //  height: double.infinity,
                width: double.infinity,
                decoration:const  BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomAppBar(StringConstrains.pendingOrder, context),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppText(
                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                            text: 'Item Name',
                            size: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins-Bold',
                          ),
                          AppText(
                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                            text: 'Quantity',
                            size: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins-Bold',
                          ),
                          AppText(
                            text: 'Date',
                            size: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins-Bold',
                          ),
                        ],
                      ),
                    ),
                    const Divider(
                      thickness: 1,
                      color: ColorConstraint.black87,
                      height: 0,
                    ),
                    getPendingOrderModel.data == null || getPendingOrderModel.data!.isEmpty
                        ? Expanded(child: Center(child: AppText(text: 'No pending order', size: 20)))
                        : Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.symmetric(vertical: 15),
                              itemCount: getPendingOrderModel.data!.length ?? 0,
                              // physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 30.0, right: 15, top: 8, bottom: 8),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding: const EdgeInsets.only(right: 30.0),
                                              child: AppText(
                                                /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                                                text: getPendingOrderModel.data![index].customerName ?? '',
                                                size: 15,
                                                fontWeight: FontWeight.w600,
                                                // fontFamily: 'Poppins-Bold',
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: AppText(
                                              text: '2',
                                              size: 15,
                                              fontWeight: FontWeight.w600,
                                              // fontFamily: 'Poppins-Bold',
                                            ),
                                          ),
                                          AppText(
                                            text: '${dMMMyyy(getPendingOrderModel.data![index].vchDate ?? '')}',
                                            size: 13,
                                            fontWeight: FontWeight.w600,
                                            // fontFamily: 'Poppins-Bold',
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Divider(thickness: 1, color: ColorConstraint.black38),
                                  ],
                                );
                              },
                            ),
                          ),
                    Padding(
                      padding: const EdgeInsets.only(left: 40, right: 40, bottom: 20, top: 10),
                      child: AppButton(
                          text: StringConstrains.continueShopping,
                          size: 20,
                          buttonColor: ColorConstraint.appPrimaryColor,
                          redius: BorderRadius.all(Radius.circular(30)),
                          fontFamily: 'Poppins-Medium.ttf',
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OrderScreen(),
                                ));
                          }),
                    ),
                  ],
                ),
              ),
            )
          : circularProgressLoader(),
    );
  }
}
