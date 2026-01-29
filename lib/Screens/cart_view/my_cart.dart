import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_confirm_screen.dart';
import 'package:product_delivery_app/Screens/OrderScreen/order_screen.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/mycartlist_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';
import 'package:product_delivery_app/widgets/textfield_maxline.dart';

class MyCart extends StatefulWidget {
  String id = '';

  MyCart({Key? key, required this.id}) : super(key: key);

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  MyCartList myCartList = MyCartList();

  bool isLoading = true;
  bool isPlace = true;
  List<int> quantity = [];

  TextEditingController transportationName = TextEditingController();
  TextEditingController bookingPlace = TextEditingController();

  @override
  void initState() {
    myCartDetail();
    super.initState();
  }

  Future<void> myCartDetail() async {
    isLoading = false;
    setState(() {});
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getCartCustomer + widget.id,
      header: getHeaderWithToken(await getToken()),
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      quantity.clear();
      myCartList = MyCartList.fromJson(response);

      for (int i = 0; i < myCartList.data!.length; i++) {
        setState(() {
          quantity.add(myCartList.data![i].qty! ?? 0);
        });

        print(quantity);
      }
    }
    print(response);

    isLoading = true;
    setState(() {});
  }

  Future<void> removeCart(int id) async {
    var response = await NetworkService().getApiCall(
      context: context,
      url: '${ApiConstant.removeCartItem}${id}',
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      //  myCartList=MyCartList.fromJson(response);

      //  displayToast(response['message']);
    }
    print(response);
    myCartDetail();

    setState(() {});
  }

  Future<void> clearCart() async {
    try {
      var response = await NetworkService().getApiCall(
        context: context,
        url: '${ApiConstant.clearAllCartItem}${widget.id}',
        header: getHeaderWithToken(await getToken()),
      );

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        //  myCartList=MyCartList.fromJson(response);
        Navigator.pop(context);
        //  displayToast(response['message']);
      }
      print(response);
      myCartDetail();
    } catch (e) {
      print('kjsdhfgj');
      print(e);
    }

    setState(() {});
  }

  Future<void> placeOrder() async {
    setState(() {
      isPlace = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.placeOrder,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'customer_id': int.parse(widget.id),
        'transport_name': transportationName.text,
        'booking_place': bookingPlace.text,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print(response);
      displayToast(response['message']);
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OrderConfirmScren(),
          ));
      setState(() {});
    } else {
      displayToast(response['message']);
    }
    setState(() {
      isPlace = true;
    });
    print('object');
    print(response);
  }

  Future<void> updateQty(int qty, int proID) async {
    setState(() {
      isPlace = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.updateQty,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'cart_id': proID,
        'qty': qty,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      //displayToast(response['message']);
      //   myCartDetail();
      setState(() {});
    } else {
      displayToast(response['message']);
    }
    setState(() {
      isPlace = true;
    });
    print('object');
    print(response);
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
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                  color: ColorConstraint.appSecondaryColor,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomAppBarForMyCart(StringConstrains.mycart, context, () {
                      clearCartDataAlert(context);
                    }),
                    SizedBox(
                      height: 10,
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.all(0),
                        itemCount: myCartList.data == null ? 0 : myCartList.data!.length ?? 0,
                        //    physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            child: InkWell(
                              /*onTap: () async {

                               await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SingleProduct(index: index,id: widget.id),
                                    ));
                               await myCartDetail();
                              },*/
                              child: Container(
                                //  height: 120,
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                    color: ColorConstraint.listCardColor,
                                    borderRadius: BorderRadius.all(Radius.circular(20)),
                                    boxShadow: [BoxShadow(blurRadius: 2, offset: Offset(0, 2), color: ColorConstraint.black38)]),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 20.0, top: 10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      /*Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                        child: Container(
                                          height: 100,
                                          width: 110,
                                          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(ImagesConstrains.carImage), fit: BoxFit.fitWidth)),
                                        ),
                                      ),*/
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(right: 8),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Expanded(
                                                          flex: 10,
                                                          child: AppText(
                                                            text: myCartList.data![index].productName!,
                                                            size: 18,
                                                            fontWeight: FontWeight.bold,
                                                            fontFamily: 'Poppins-Bold',
                                                          ),
                                                        ),
                                                        Spacer(),
                                                        InkWell(
                                                          onTap: () {
                                                            showAlertDialog(context, index);
                                                          },
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              shape: BoxShape.circle,
                                                              color: ColorConstraint.primarygreen,
                                                            ),
                                                            width: 22,
                                                            height: 22,
                                                            child: Icon(Icons.clear, size: 15),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        AppText(
                                                          text: '\$${myCartList.data![index].productPrice}',
                                                          fontFamily: 'Poppins-Bold',
                                                          size: 16,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                        Spacer(),
                                                        InkWell(
                                                          onTap: () {
                                                            setState(() {
                                                              quantity[index] > 1 ? quantity[index]-- : '';
                                                              quantity[index] > 1 ? updateQty(quantity[index], myCartList.data![index].id!) : '';
                                                            });
                                                          },
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 3.0, right: 10, top: 2, bottom: 2),
                                                            child: AppText(
                                                              text: '-',
                                                              fontFamily: 'Poppins-Bold',
                                                              size: 16,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        AppText(
                                                          text: quantity[index].toString(),
                                                          size: 14,
                                                          fontFamily: 'Poppins-Bold',
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 2.0, bottom: 2, right: 2, left: 10),
                                                          child: InkWell(
                                                            onTap: () {
                                                              setState(() {
                                                                quantity[index]++;
                                                              });

                                                              updateQty(quantity[index], myCartList.data![index].id!);
                                                            },
                                                            child: Padding(
                                                              padding: const EdgeInsets.all(2.0),
                                                              child: AppText(
                                                                text: '+',
                                                                size: 16,
                                                                fontFamily: 'Poppins-Bold',
                                                                fontWeight: FontWeight.bold,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: 2,
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(right: 10.0, bottom: 10),
                                                      child: AppText(
                                                        text: '${myCartList.data![index].narration ?? ''}',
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
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    myCartList.data == null
                        ? SizedBox()
                        : isPlace
                            ? SizedBox(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: AppButton(
                                            text: StringConstrains.placeOrder,
                                            size: 20,
                                            redius: BorderRadius.circular(30),
                                            txtColor: myCartList.data!.length != 0 && myCartList.data != null ? ColorConstraint.primarywhite : Colors.white12,
                                            buttonColor: ColorConstraint.appPrimaryColor,
                                            onTap: () {
                                              transportationConform(context);
                                            }),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: AppButton(
                                            text: StringConstrains.continueShopping,
                                            size: 16,
                                            redius: BorderRadius.circular(30),
                                            txtColor: ColorConstraint.primaryblack,
                                            buttonColor: ColorConstraint.btnColor,
                                            border: Border.all(color: ColorConstraint.appPrimaryColor),
                                            onTap: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => OrderScreen(
                                                      customerIdSuper: widget.id,
                                                    ),
                                                  ));
                                            }),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : const CircularProgressIndicator(
                                color: ColorConstraint.black76,
                              ),
                    const SizedBox(
                      height: 15,
                    ),
                  ],
                ),
              ),
            )
          : circularProgressLoader(),
    );
  }

  showAlertDialog(BuildContext context, int index) {
    Widget okButton = TextButton(
      child: Text("Remove",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {
        await removeCart(myCartList.data![index].id!);
        Navigator.pop(context);
      },
    );
    Widget cancelButton = TextButton(
      child: Text("Cancel",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () {
        Navigator.pop(context);
      },
    );

    AlertDialog alert = AlertDialog(
      backgroundColor: ColorConstraint.appSecondaryColor,
      title: Text("Remove Cart"),
      content: Text("Are you sure, do you want to remove item?"),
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

/*  placeDataAlert(BuildContext context) {


    Widget okButton = TextButton(
      child: Text("Place order"),
      onPressed: () async {

        myCartList.data!.length !=0 && myCartList.data !=null ?  placeOrder():null;
        Navigator.pop(context);
      },
    );
    Widget cancelButton = TextButton(
      child: Text("Cancel"),
      onPressed: () {
        Navigator.pop(context);
      },
    );


    AlertDialog alert = AlertDialog(
      title: Text("Place order"),
      content: Text("Are you sure, do you want to place order?"),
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
  }*/

  clearCartDataAlert(BuildContext context) {
    Widget okButton = TextButton(
      child: Text("Clear cart"),
      onPressed: () async {
        clearCart();

        Navigator.pop(context);
      },
    );
    Widget cancelButton = TextButton(
      child: Text("Cancel"),
      onPressed: () {
        Navigator.pop(context);
      },
    );

    AlertDialog alert = AlertDialog(
      title: Text("Clear cart"),
      content: Text("Are you sure, do you want to clear cart?"),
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

  Future<void> transportationConform(
    BuildContext context,
  ) {
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              backgroundColor: ColorConstraint.appSecondaryColor,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
              content: Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: SizedBox(
                    height: 200,
                    width: 550,
                    child: Column(children: [
                      TextFieldMaxLine(
                        controller: transportationName,

                        borderColor: ColorConstraint.appPrimaryColor,
                        //  textAlign1: TextAlign.center,
                        hintText: 'Transport Name',
                        maxLine: 1,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFieldMaxLine(
                        borderColor: ColorConstraint.appPrimaryColor,
                        controller: bookingPlace,
                        //      textAlign1: TextAlign.center,
                        hintText: 'Booking Place',
                        maxLine: 1,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: AppButton(
                            text: 'Confirm',
                            size: 20,
                            buttonColor: ColorConstraint.appPrimaryColor,
                            redius: const BorderRadius.all(Radius.circular(30)),
                            onTap: () {
                              if (transportationName.text == '') {
                                displayToast('Transportation name is required');
                              } else if (bookingPlace.text == '') {
                                displayToast('Booking place is required');
                              } else {
                                myCartList.data!.length != 0 && myCartList.data != null ? placeOrder() : null;

                                Navigator.pop(context);
                              }
                            }),
                      ),
                    ])),
              ),
            );
          });
        });
  }
}
