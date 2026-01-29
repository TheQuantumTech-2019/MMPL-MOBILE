import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_screen.dart';
import 'package:product_delivery_app/Screens/cart_view/my_cart.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/get_cart_custoner_list_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class CustomerList extends StatefulWidget {
  const CustomerList({super.key});

  @override
  State<CustomerList> createState() => _CustomerListState();
}

class _CustomerListState extends State<CustomerList> {
  bool isLoading = true;

  GetCartCustomerList getCartCustomerList = GetCartCustomerList();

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
        url: ApiConstant.cartCustomerList,
        header: getHeaderWithToken(await getToken()),
      );
      print('vgfrgfvgv ${response}');

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        getCartCustomerList = GetCartCustomerList.fromJson(response);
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
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: SingleChildScrollView(
                  child: Column(

                    children: [

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Center(
                        child: AppText(text:'CART LIST' , size: 20,
                          fontFamily: 'Poppins-Bold',),
                      ),
                    ),
                    //  CustomAppBar('CART LIST', context),
                      getCartCustomerList.data?.length != 0 && getCartCustomerList != Null
                          ? ListView.builder(
                              padding: EdgeInsets.only(top: 30),
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: getCartCustomerList.data != [] ? getCartCustomerList.data!.length : 0,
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
                                                builder: (context) => MyCart(
                                                  id: getCartCustomerList.data![index].id.toString() ?? '',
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
                                            getCartCustomerList.data![index].name ?? '',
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
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 130.0),
                              child: AppText(text: 'Cart is empty', size: 20),
                            ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60, right: 60, top: 100),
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
                ),
              )
            : circularProgressLoader(),
      ),
    );
  }
}
