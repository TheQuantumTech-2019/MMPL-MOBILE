import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_screen.dart';
import 'package:product_delivery_app/Screens/cart_view/OrderListDeatils.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/order_list_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class OrderDetailByCustomerList extends StatefulWidget {
  const OrderDetailByCustomerList({super.key});

  @override
  State<OrderDetailByCustomerList> createState() => _OrderDetailByCustomerListState();
}

class _OrderDetailByCustomerListState extends State<OrderDetailByCustomerList> {
  bool isLoading = true;

  OrderListModel orderListModel = OrderListModel();

  @override
  void initState() {
    cartCustomerList();
    // TODO: implement initState
    super.initState();
  }




  Future<void> cartCustomerList() async {
    isLoading = false;
    setState(() {});



    try {
      var response = await NetworkService().getApiCall(
        context: context,
        url: ApiConstant.orderList,
        header: getHeaderWithToken(await getToken()),
      );
      print('vgfrgfvgv ${response}');

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        orderListModel = OrderListModel.fromJson(response);
      } else {
        displayToast(response['message']);
      }
      print(response);

      isLoading = true;
      setState(() {});
    } on Exception catch (e) {
      isLoading = true;
      setState(() {});
      // TODO
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: isLoading
            ? Container(
                //height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 30.0),
                      child: CustomAppBar('ORDER LIST', context),
                    ),
                    orderListModel.data != [] && OrderListModel != Null
                        ? Expanded(
                          child: ListView.builder(
                              padding: EdgeInsets.only(top: 30),
                            //  shrinkWrap: true,
                              //physics: NeverScrollableScrollPhysics(),
                              itemCount: orderListModel.data != [] ? orderListModel.data!.length : 0,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 18),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => OrderDetailsListData(
                                                  customerId: orderListModel.data![index].id.toString() ?? '',
                                                ),
                                              ));
                                        },
                                        child: ListTile(
                                          leading: Container(
                                            width: 50,
                                            height: 50,
                                            decoration: const BoxDecoration(color: ColorConstraint.listCardColor, shape: BoxShape.circle),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Container(
                                                  height: 27,
                                                  width: 26,
                                                  decoration: const BoxDecoration(shape: BoxShape.circle, image: DecorationImage(image: AssetImage(ImagesConstrains.profile))),
                                                ),
                                              ],
                                            ),
                                          ),
                                          title: Text(
                                            orderListModel.data![index].customerName ?? '',
                                            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, fontFamily: 'Poppins-Bold'),
                                          ),
                                          trailing: const Icon(
                                            Icons.arrow_forward_ios_sharp,
                                            size: 15,
                                            color: ColorConstraint.primaryblack,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Divider(thickness: 1),
                                  ],
                                );
                              },
                            ),
                        )
                        : Padding(
                            padding: const EdgeInsets.only(top: 120.0),
                            child: AppText(text: 'Data Not Available', size: 20),
                          ),
                    Padding(
                      padding: const EdgeInsets.only(left: 30, right: 30, top: 10,bottom: 10),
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
                                  builder: (context) =>  OrderScreen(),
                                ));
                          }),
                    ),

                  ],
                ),
              )
            :circularProgressLoader(),
      ),
    );
  }
}
