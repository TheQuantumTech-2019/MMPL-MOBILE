import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';

import 'package:product_delivery_app/model/get_outstanding_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';

class ViewOutstanding extends StatefulWidget {
  String customerId = '';
  ViewOutstanding({Key? key, required this.customerId}) : super(key: key);

  @override
  State<ViewOutstanding> createState() => _ViewOutstandingState();
}

class _ViewOutstandingState extends State<ViewOutstanding> {
  GetOutStandingModel getOutStandingModel = GetOutStandingModel();
  bool isLoading = true;

  double totalAmount = 0;

  @override
  void initState() {
    log("customer id ${widget.customerId}");
    getOutStanding();
    super.initState();
  }

  Future<void> getOutStanding() async {
    isLoading = true;
    totalAmount = 0;
    setState(() {});

    try {
      var response = await NetworkService().getApiCall(
        context: context,
        url: '${ApiConstant.getOutStanding}${widget.customerId}',
        header: getHeaderWithToken(await getToken()),
      );

      log("Response::::::::${response}");
      isLoading = false;
      setState(() {});
      // ✅ Always parse response
      getOutStandingModel = GetOutStandingModel.fromJson(response);

      // ✅ Calculate total safely
      if (getOutStandingModel.data != null &&
          getOutStandingModel.data!.outstanding!.isNotEmpty) {
        for (var item in getOutStandingModel.data!.outstanding!) {
          totalAmount += double.tryParse(item.pendingAmount ?? '0') ?? 0.0;
        }
      }
    } catch (e) {
      debugPrint('Outstanding API error: $e');
    }

    // ✅ ALWAYS stop loader
    isLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: !isLoading
          ? Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Container(
                //  height: double.infinity,
                width: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(50),
                      topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomAppBar(StringConstrains.viewOutstanding, context),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppText(
                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                            text: 'Reference No',
                            size: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins-Bold',
                          ),
                          const Spacer(),
                          AppText(
                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                            text: 'Date',
                            size: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins-Bold',
                          ),
                          const Spacer(),
                          AppText(
                            text: 'Amount',
                            size: 16,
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
                    getOutStandingModel.data == null ||
                            getOutStandingModel.data!.outstanding!.isEmpty
                        ? Expanded(
                            child: Center(
                                child: AppText(
                            text: 'No outstanding',
                            size: 20,
                            fontFamily: 'Poppins-Regular',
                          )))
                        : Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.symmetric(vertical: 15),
                              itemCount: getOutStandingModel.data != [] &&
                                      getOutStandingModel.data != null
                                  ? getOutStandingModel
                                      .data!.outstanding!.length
                                  : 0,
                              // physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20.0, vertical: 8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          AppText(
                                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                                            text: getOutStandingModel
                                                    .data!
                                                    .outstanding![index]
                                                    .referenceNo ??
                                                '',
                                            size: 14,
                                            fontWeight: FontWeight.w600,
                                            // fontFamily: 'Poppins-Bold',
                                          ),
                                          const Spacer(),
                                          AppText(
                                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                                            text: dMMMyyy(getOutStandingModel
                                                    .data!
                                                    .outstanding?[index]
                                                    .dueOn
                                                    .toString() ??
                                                ''),
                                            size: 14,
                                            fontWeight: FontWeight.w600,
                                            // fontFamily: 'Poppins-Bold',.
                                            
                                          ),
                                          const Spacer(),
                                          AppText(
                                            text:
                                                '${getOutStandingModel.data!.outstanding![index].pendingAmount}',
                                            size: 14,
                                            fontWeight: FontWeight.w600,
                                            // fontFamily: 'Poppins-Bold',
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Divider(
                                        thickness: 1,
                                        color: ColorConstraint.black38),
                                  ],
                                );
                              },
                            ),
                          ),
                    getOutStandingModel.data == null ||
                            getOutStandingModel.data!.outstanding!.isEmpty
                        ? SizedBox()
                        : Padding(
                            padding: const EdgeInsets.only(
                                right: 30, top: 8, bottom: 15),
                            child: AppText(
                              text: 'Total : ${totalAmount.toStringAsFixed(2)}',
                              size: 18,
                              //fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins-Bold',
                            ),
                          ),
                  ],
                ),
              ),
            )
          : circularProgressLoader(),
    );
  }
}
