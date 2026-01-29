import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/OrderDetailsList.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';

import 'package:product_delivery_app/widgets/app_text.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({Key? key}) : super(key: key);

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  OrderDetailsList orderDetailsList=OrderDetailsList();
  bool isLoading=true;

  @override
  void initState() {
    getOrderDetails();
    super.initState();
  }


  Future<void> getOrderDetails() async {
    isLoading=false;
    setState(() {

    });
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.baseUrl+'/orderList',
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {


      orderDetailsList = OrderDetailsList.fromJson(response);


      setState(() {});
    }
    print(response);

    isLoading=true;
    setState(() {

    });

  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body:isLoading?Padding(
        padding: const EdgeInsets.only(top: 70),
        child: Container(
          //  height: double.infinity,
          width: double.infinity,
          decoration:const BoxDecoration(
            borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
            color: ColorConstraint.appSecondaryColor,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomAppBar(StringConstrains.orderDetailscap,context),

              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  itemCount:orderDetailsList.data!.length??0,
                 // physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8,right: 4,top: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Container(
                                  height: 80,
                                  width: 85,
                                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(ImagesConstrains.carImage), fit: BoxFit.cover)),
                                ),
                              ),
                              Expanded(
                                child: Row(

                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,

                                        children: [
                                          AppText(
                                            /*${eeDDMMMYYYY(orderDetailsList.data![0].datetime??'')}*/
                                            text: 'Delivered on Aug 31, Sunday ',
                                            size: 17,
                                            fontWeight: FontWeight.bold,fontFamily: 'Poppins-Bold',
                                          ),
                                          SizedBox(height: 3,),
                                          AppText(
                                            text: 'Product name',
                                            size: 14,
                                          ),

                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                        Divider(thickness: 1,color: ColorConstraint.black38),
                      ],
                    );
                  },
                ),
              ),



            ],
          ),
        ),
      ):Center(child: CircularProgressIndicator(color: ColorConstraint.black76)),
    );
  }
}
