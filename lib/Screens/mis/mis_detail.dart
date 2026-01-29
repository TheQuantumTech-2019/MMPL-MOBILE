import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/view_outstanding.dart';
import 'package:product_delivery_app/Screens/pending_order/pending_orderList.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/customer_list_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/textfield_maxline.dart';

class MisDetail extends StatefulWidget {
  String? customerIdSuper;

  MisDetail({Key? key, this.customerIdSuper}) : super(key: key);

  @override
  State<MisDetail> createState() => _MisDetailState();
}

class _MisDetailState extends State<MisDetail> {
  List<Data> customerListModel = [];
  List<Data> customerListModelTemp = [];

  String customerId = '';
  TextEditingController customerName = TextEditingController();

  bool isLoading = true;

  @override
  initState() {
    customerListApi();

//print(getHeaderWithToken(await getToken()));
    // TODO: implement initState
    super.initState();
  }

  Future<void> customerListApi() async {
    setState(() {
      isLoading = false;
    });
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getCustomer,
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      //customerListselected.clear();0
      customerListModelTemp.clear();
      customerListModel.clear();

      CustomerListModel customerListModel10 = CustomerListModel();
      customerListModel10 = CustomerListModel.fromJson(response);

      //  customerListModel = customerListModel10.data!;
      customerListModelTemp = customerListModel10.data!;
    }
    print(response);

    setState(() {
      isLoading = true;
    });

    setState(() {});
  }

  void searchCustomer(value) {
    print(customerListModel.length);
    print(' jkhzjdhfj ${customerListModelTemp.length}');
    if (value == '') {
      setState(() {
        customerId = '';
        customerListModel.clear();
        customerListModel = [];
      });
    } else {
      customerListModel = customerListModelTemp.where((element) => element.name.toString().toLowerCase().contains(value.toLowerCase())).toList();
    }

    // print(productListModel.data?[0].name??'');

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: isLoading
            ? Stack(
                children: [
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                      color: ColorConstraint.appSecondaryColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomAppBar2(StringConstrains.orderTextCapital, context),
                          const SizedBox(
                            height: 20,
                          ),
                          TextFieldMaxLine(
                            borderColor: ColorConstraint.appPrimaryColor,
                            onTap: () {},
                            onChange: (value) {
                              searchCustomer(value);
                            },
                            controller: customerName,
                            hintText: 'Customer Name',
                            maxLine: 1,
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              Expanded(
                                child: AppButton(
                                    height: 35,
                                    text: 'View Outstanding',

                                    size: 16,
                                    redius: BorderRadius.circular(30),
                                    txtColor: customerId == '' ? ColorConstraint.primarygrey : ColorConstraint.primaryblack,
                                    buttonColor: ColorConstraint.homeCard,
                                    // border: Border.all(color: ColorConstraint.appPrimaryColor),
                                    onTap: () {
                                      customerId == ''
                                          ? ''
                                          : Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => ViewOutstanding(
                                                  customerId: customerId,
                                                ),
                                              ));
                                    }),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: AppButton(
                                    height: 35,
                                    text: 'Ledger Details',
                                    size: 16,
                                    redius: BorderRadius.circular(30),
                                    txtColor: customerId == '' ? ColorConstraint.primarygrey : ColorConstraint.primaryblack,
                                    buttonColor: ColorConstraint.homeCard,
                                    onTap: () {
                                      customerName.text == ''
                                          ? ''
                                          : '' ; /*Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => PendingOrderList(
                                                  customerId: customerId,
                                                ),
                                              ));*/
                                    }),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 130,
                    left: 25,
                    right: 25,
                    child: customerListModel.isEmpty || customerListModel.length == 0
                        ? const SizedBox()
                        : Container(
                            height: 154,
                            width: 343,
                            decoration:
                                BoxDecoration(color: ColorConstraint.listCardColor, borderRadius: BorderRadius.all(Radius.circular(12)), border: Border.all(color: ColorConstraint.appPrimaryColor)),
                            child: customerListModel.isNotEmpty
                                ? ListView.builder(
                                    itemCount: customerListModel.length,
                                    padding: const EdgeInsets.all(0),
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        onTap: () {
                                          if (customerId == customerListModel[index].id) {
                                            customerId = '';
                                          } else {
                                            customerId = customerListModel[index].id.toString();
                                            customerName.text = customerListModel[index].name!;
                                            customerListModel.clear();
                                          }

                                          setState(() {});
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 2.0, bottom: 5),
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: customerId == customerListModel[index].id.toString() ? ColorConstraint.appPrimaryColor : ColorConstraint.transperent,
                                                borderRadius: const BorderRadius.all(Radius.circular(12))),
                                            child: Padding(
                                              padding: const EdgeInsets.only(top: 5.0, bottom: 5, left: 20),
                                              child: AppText(
                                                text: customerListModel[index].name ?? '',
                                                size: 18,
                                                fontFamily: 'Poppins-Regular',
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                : Center(
                                    child: AppText(text: 'No Data', size: 15),
                                  ),
                          ),
                  ),
                ],
              )
            : circularProgressLoader(),
      ),
    );
  }
}
