import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/OrderScreen/view_outstanding.dart';
import 'package:product_delivery_app/Screens/cart_view/my_cart.dart';
import 'package:product_delivery_app/Screens/pending_order/pending_orderList.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/customer_list_model.dart';
import 'package:product_delivery_app/model/product_list_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';
import 'package:product_delivery_app/widgets/textfield_maxline.dart';

class OrderScreen extends StatefulWidget {
  String? customerIdSuper;

  OrderScreen({Key? key, this.customerIdSuper}) : super(key: key);

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  List<Data> customerListModel = [];
  List<Data> customerListModelTemp = [];

  // ProductListModel tempProductListModel = ProductListModel();

  List<Dataproduct> productListModel = [];
  List<Dataproduct> tempProductListModel = [];

  int quentity = 1;
  List<int> quantitylist = [1];
  List<TextEditingController> quantityListController=[TextEditingController()];

  TextEditingController narration = TextEditingController();
  List<TextEditingController> narrationList = [TextEditingController()];

  String customerId = '';
  String productId = '';
  List productIdList = [0];

  TextEditingController customerName = TextEditingController();

  TextEditingController productItem = TextEditingController();
  List<TextEditingController> productItemList = [TextEditingController()];

  bool isLoading = true;
  bool isAdd = true;

  String productPrice = '';
  List productPriceList = [''];
  int customerIndex = 0;

  int moreOrder = 1;
  int selectedOrder = 0;
  bool removeData = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  initState() {
    customerListApi();

//print(getHeaderWithToken(await getToken()));
    // TODO: implement initState
    super.initState();
  }


  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      placeOrder();
      // TODO: Perform login authentication
    }
  }



  Future<void> customerListApi() async {
    narration.text = '';
    quentity = 1;
    moreOrder = 1;

    quantitylist.clear();
    narrationList.clear();
    productIdList.clear();
    productItemList.clear();
    productPriceList.clear();

    quantitylist = [1];
    quantityListController.first.text='1';
    narrationList = [TextEditingController()];
    productIdList = [0];
    productItemList = [TextEditingController()];
    productPriceList = [''];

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


      if(widget.customerIdSuper !=null) {
        customerListModel = customerListModelTemp.where((element) => element.id.toString() == widget.customerIdSuper).toList();

        print('jhgasdjhgdjhasgdj ${customerListModel}');
        print('jhgasdjhgdjhasgdj ${widget.customerIdSuper}');

        if(customerListModel.isNotEmpty) {
          customerName.text = customerListModel.first.name ?? '';
          customerId = customerListModel.first.id.toString() ?? '';
        }
        customerListModel.clear();
      }



    }
    print(response);

    productListApi();
    setState(() {});
  }

  Future<void> productListApi() async {
    try {
      var response = await NetworkService().getApiCall(
        context: context,
        url: ApiConstant.productList,
        header: getHeaderWithToken(await getToken()),

      );

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        tempProductListModel.clear();
        productListModel.clear();

        ProductListModel productListModel10 = ProductListModel();

        productListModel10 = ProductListModel.fromJson(response);

        tempProductListModel = productListModel10.data!;




        setState(() {});
      }
      print(response);
    } on Exception catch (e) {
      // TODO
      isLoading = true;
      setState(() {});
    }
    isLoading = true;
    setState(() {});
  }

  Future<void> placeOrder() async {
    setState(() {
      isAdd = false;
    });
    try {
      var response = await NetworkService().postFormDataApiCall(
        context: context,
        url: ApiConstant.addCart,
        header: getHeaderWithToken(await getToken()),
        urlBody: {
          'customer_id': customerId,
          "product": [
            for (int i = 0; i < productPriceList.length; i++)
              {
                'product_id': productIdList[i],
                'qty': quantitylist[i],
                'product_price': productPriceList[i],
                'narration': narrationList[i].text.toString(),
              }
          ]
        },
        //   urlBody: {'user_id': userName.text, 'password': password.text},
      );

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        print(response);
        displayToast(response['message']);

        if ('Product Already Add To Cart !' == response['message']) {
        } else {
          await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MyCart(
                  id: customerId,
                ),
              ));
          await customerListApi();
        }

        //setState(() {});
      }
      print('object');
      print(response);
    } on Exception catch (e) {
      print(e);
      setState(() {
        isAdd = true;
      });
      // TODO
    }
    setState(() {
      isAdd = true;
    });
  }

  void searchProduct(value) {


    if (value == '') {
      setState(() {
        productId = '';
        productListModel.clear();
        productListModel = [];
      });
    } else {
      productListModel = tempProductListModel.where((element) => element.name.toString().toLowerCase().contains(value.toLowerCase()) && !productIdList.contains(element.id)).toList();
    }

    // print(productListModel.data?[0].name??'');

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
      body: isLoading
          ? SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Stack(
                  children: [
                    Form(
                      key: _formKey,
                      child: Container(
                        // height: double.infinity,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)),
                          color: ColorConstraint.appSecondaryColor,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 25),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  CustomAppBar2(StringConstrains.orderTextCapital, context),
                                  SizedBox(
                                    height: 20,
                                  ),


                                  TextFieldMaxLine(
                                    onTap: () {},
                                   borderColor: ColorConstraint.appPrimaryColor,
                                    errorMsg: 'Please select customer',
                                    onChange: (value) {
                                    if (value.toString().length>2) {
                                      searchCustomer(value);
                                    }else{
                                      setState(() {
                                        customerId = '';
                                        customerListModel.clear();
                                        customerListModel = [];
                                      });
                                    }

                                      },

                                    controller: customerName,
                                    hintText: 'Customer Name',
                                    maxLine: 1,
                                  ),
                                  const SizedBox(
                                    height: 25,
                                  ),
                                  for (int i = 0; i < moreOrder; i++)
                                    Stack(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            i == 0
                                                ? SizedBox()
                                                : Row(
                                                    children: [
                                                      AppText(text: 'Item ${i + 1}', size: 16),
                                                      Spacer(),
                                                      InkWell(
                                                          onTap: () async {
                                                            if (moreOrder == 1) {
                                                              productIdList = [0];
                                                              quantitylist = [1];
                                                              quantityListController=[TextEditingController()];
                                                              productItemList = [TextEditingController()];
                                                              narrationList = [TextEditingController()];
                                                              productPriceList = [''];
                                                              setState(() {});
                                                            } else {
                                                              await showAlertDialog(context, i);
                                                            }
                                                          },
                                                          child: Padding(
                                                            padding: const EdgeInsets.all(3.0),
                                                            child: const Image(image: AssetImage(ImagesConstrains.deleteIcon), width: 15, height: 17),
                                                          )),
                                                      const SizedBox(
                                                        width: 8,
                                                      ),
                                                    ],
                                                  ),
                                            i == 0
                                                ? const SizedBox()
                                                : const SizedBox(
                                                    height: 10,
                                                  ),
                                            TextFieldMaxLine(

                                              onTap: () {},
                                              borderColor: ColorConstraint.appPrimaryColor,
                                              errorMsg: 'Please select product',
                                              onChange: (value) {

                                                print(value.toString().length);
                                                if (value.toString().length>2) {
                                                  searchProduct(value);
                                                  selectedOrder = i;
                                                }else{
                                                  productId = '';
                                                  productListModel.clear();
                                                  productListModel = [];
                                                  setState(() {

                                                  });
                                                }

                                                },
                                              hintText: 'Item',
                                              maxLine: 1,
                                              controller: productItemList[i],
                                            ),
                                            const SizedBox(
                                              height: 28,
                                            ),
                                            Container(
                                              height: 50,
                                              decoration: const BoxDecoration(
                                                color: ColorConstraint.listCardColor,
                                                borderRadius: BorderRadius.all(Radius.circular(12)),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(right: 15.0,left: 15),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.center,

                                                  children: [
                                                    AppText(text: StringConstrains.quantity, size: 16, txtColor: ColorConstraint.black54),
                                                   /* TextField(
                                                      //controller: amountList[i],
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.allow(
                                                          RegExp(
                                                            r'^[0-9]*[.]?[0-9]*',
                                                          ),
                                                        ),
                                                      ],
                                                      onChanged: (value){
                                                        setState(() {
                                                          quantitylist[i]=double.parse(value);
                                                        });

                                                      },
                                                      keyboardType: TextInputType.number,
                                                      decoration: InputDecoration(
                                                        border: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(12.0)),
                                                        labelStyle: const TextStyle(color: ColorConstraint.black38),
                                                        fillColor: ColorConstraint.listCardColor,
                                                        filled: true,
                                                        hintText: StringConstrains.quantity,
                                                        hintStyle: TextStyle(
                                                          fontFamily: 'Poppins-Regular',
                                                        ),

                                                      ),
                                                    ),*/


                                                    Spacer(),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                                                      child: Container(
                                                        decoration: BoxDecoration(color: ColorConstraint.appPrimaryColor, borderRadius: BorderRadius.all(Radius.circular(26))),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                          children: [
                                                            InkWell(
                                                                onTap: () {
                                                                  setState(() {
                                                                    quantitylist[i] < 2 ? null : quantitylist[i]--;
                                                                    quantityListController[i].text=quantitylist[i].toString();
                                                                  });
                                                                },
                                                                child: Padding(
                                                                  padding: const EdgeInsets.only(left: 16.0, top: 1,bottom: 1),
                                                                  child: AppText(text: '-', size: 20, txtColor: ColorConstraint.primarywhite),
                                                                )),
                                                         //   AppText(text: quantitylist[i].toString(), size: 16, txtColor: ColorConstraint.primarywhite),
                                                            Padding(
                                                              padding: const EdgeInsets.only(bottom: 6.0),
                                                              child: SizedBox(
                                                                width: 70,
                                                                child: TextField(
                                                                  controller: quantityListController[i],
                                                                  textAlign: TextAlign.center,

                                                                  //controller: amountList[i],
                                                                  inputFormatters: [
                                                                    FilteringTextInputFormatter.allow(
                                                                      RegExp(
                                                                        r'^[0-9]*[.]?[0-9]*',
                                                                      ),
                                                                    ),
                                                                  ],
                                                                  onChanged: (value){
                                                                    setState(() {
                                                                      quantitylist[i]=int.parse(value);
                                                                      quantityListController[i].text=quantitylist[i].toString();
                                                                    });

                                                                  },
                                                                  maxLength: 4,

                                                                  style: TextStyle(color: ColorConstraint.primarywhite,fontSize: 16),
                                                                  keyboardType: TextInputType.number,
                                                                  decoration: const InputDecoration(
                                                                    counterText: '',
                                                                    border: InputBorder.none,

                                                                    fillColor: ColorConstraint.transperent,
                                                                    filled: true,




                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            InkWell(
                                                                onTap: () {
                                                                  setState(() {
                                                                    quantitylist[i]<9999   ? quantitylist[i]++:'';
                                                                    quantityListController[i].text=quantitylist[i].toString();
                                                                  });
                                                                },
                                                                child: Padding(
                                                                  padding: const EdgeInsets.only(right: 16, top: 1,bottom: 1),
                                                                  child: AppText(text: '+', size: 16, txtColor: ColorConstraint.primarywhite),
                                                                )),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),














                                            const SizedBox(
                                              height: 15,
                                            ),
                                            /*  Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 8),
                                              child: Row(
                                                children: [
                                                  AppText(text: StringConstrains.itemPrice, size: 16, txtColor: ColorConstraint.black54),
                                                  Spacer(),
                                                  AppText(
                                                    text: '${productPriceList[i]}',
                                                    size: 16,
                                                    txtColor: ColorConstraint.black54,
                                                  )
                                                ],
                                              ),
                                            ),*/
                                            /* const SizedBox(
                                              height: 20,
                                            ),*/
                                            TextFieldMaxLine(
                                              onTap: () {},

                                              controller: narrationList[i],
                                              maxLine: 4,
                                              hintText: StringConstrains.narration,
                                            ),
                                            const SizedBox(
                                              height: 15,
                                            ),
                                            /* Divider(thickness: 2),
                                            const SizedBox(
                                              height: 10,
                                            ),*/
                                          ],
                                        ),
                                        Positioned(
                                          left: 0,
                                          right: 0,
                                          top: i < 1 ? 45 : 80,
                                          child: selectedOrder != i || productListModel.isEmpty || productListModel.length == 0
                                              ? SizedBox()
                                              : Container(
                                                  height: 180,
                                                  width: 343,
                                                  decoration: BoxDecoration(
                                                      color: ColorConstraint.listCardColor,
                                                      borderRadius: BorderRadius.all(Radius.circular(12)),
                                                      border: Border.all(color: ColorConstraint.appPrimaryColor)),
                                                  child: productListModel.isNotEmpty
                                                      ? ListView.builder(
                                                          itemCount: productListModel.length,
                                                          padding: EdgeInsets.all(0),
                                                          itemBuilder: (context, index) {
                                                            return InkWell(
                                                              onTap: () {
                                                                if (productIdList[i] == productListModel[index].id) {
                                                                  productIdList[i] = '';
                                                                } else {
                                                                  productId = productListModel[index].id.toString();
                                                                  productIdList[i] = productListModel[index].id;

                                                                  productItemList[i].text = productListModel[index].name!;
                                                                  productItem.text = productListModel[index].name!;
                                                                  productPriceList[i] = productListModel[index].price!;
                                                                  productListModel.clear();
                                                                }
                                                                setState(() {});
                                                              },
                                                              child: Padding(
                                                                padding: const EdgeInsets.only(top: 2.0, bottom: 5),
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                      color: productIdList[i] == productListModel[index].id ? ColorConstraint.appPrimaryColor : ColorConstraint.transperent,
                                                                      borderRadius: BorderRadius.all(Radius.circular(12))),
                                                                  child: Padding(
                                                                    padding: const EdgeInsets.only(top: 5.0, bottom: 5, left: 20),
                                                                    child: AppText(
                                                                      text: productListModel[index].name!,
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
                                    ),

                                  //InkWell( onTap: (){print('object');},  child: Container(color: Colors.red,height: 50,width: 100,)),

                                  Row(
                                    children: [
                                      Spacer(),
                                      SizedBox(
                                        width: 120,
                                        height: 35,
                                        child: AppButton(
                                            text: 'Add new item',
                                            size: 16,
                                            redius: BorderRadius.circular(30),
                                            txtColor: ColorConstraint.primaryblack,
                                            buttonColor: ColorConstraint.btnColor,
                                            border: Border.all(color: ColorConstraint.appPrimaryColor),
                                            onTap: () {
                                              setState(() {
                                                productIdList.add(0);
                                                quantitylist.add(1);
                                                quantityListController.add(TextEditingController());
                                                quantityListController.last.text='1';
                                                productItemList.add(TextEditingController());
                                                narrationList.add(TextEditingController());
                                                productPriceList.add('');

                                                print("dgfgdf${productItemList.length}");
                                                moreOrder++;
                                              });

                                              //  onTap();
                                            }),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                    height: 30,
                                  ),

                                  Row(
                                    children: [
                                      Expanded(
                                        child: AppButton(
                                            height: 35,

                                            text: 'View Outstanding',
                                            size: 16,
                                           // fontFamily:'Poppins-Regular',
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
                                            text: 'Pending Order',
                                            size: 16,
                                         //  fontFamily:'Poppins-Regular',
                                            redius: BorderRadius.circular(30),
                                            txtColor: customerId == '' ? ColorConstraint.primarygrey : ColorConstraint.primaryblack,
                                            buttonColor: ColorConstraint.homeCard,
                                            onTap: () {
                                              customerName.text == ''
                                                  ? ''
                                                  : Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) => PendingOrderList(
                                                          customerId: customerId,
                                                        ),
                                                      ));
                                            }),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                    height: 40,
                                  ),

                                  isAdd
                                      ? AppButton(
                                          text: StringConstrains.submit,
                                          size: 20,
                                          redius: BorderRadius.all(Radius.circular(30)),
                                          txtColor: ColorConstraint.primarywhite,
                                          buttonColor: ColorConstraint.appPrimaryColor,
                                          onTap: () {
                                            /*if (customerId == '') {
                                              displayToast('Please select customer');
                                            } else if (productIdList.contains(0)) {
                                              displayToast('Please select product');
                                            } else {*/


                                              _submitForm();


                                           // }
                                          })
                                      : Center(child: CircularProgressIndicator(color: ColorConstraint.black76)),
                                  const SizedBox(
                                    height: 180,
                                  ),
                                ],
                              ),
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
                          ? SizedBox()
                          : Container(
                              height: 154,
                              width: 343,
                              decoration:
                                  BoxDecoration(color: ColorConstraint.listCardColor, borderRadius: BorderRadius.all(Radius.circular(12)), border: Border.all(color: ColorConstraint.appPrimaryColor)),
                              child: customerListModel.isNotEmpty
                                  ? ListView.builder(
                                      itemCount: customerListModel.length,
                                      padding: EdgeInsets.all(0),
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
                                            customerIndex = index;

                                            setState(() {});
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.only(top: 2.0, bottom: 5),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color: customerId == customerListModel[index].id.toString() ? ColorConstraint.appPrimaryColor : ColorConstraint.transperent,
                                                  borderRadius: BorderRadius.all(Radius.circular(12))),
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

        ),
      ) :circularProgressLoader(),
    );
  }

  showAlertDialog(BuildContext context, i) {
    Widget okButton = TextButton(
      child: const Text("Remove",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {
        moreOrder--;
        productIdList.removeAt(i);
        quantitylist.removeAt(i);
        quantityListController.removeAt(i);
        productItemList.removeAt(i);
        narrationList.removeAt(i);
        productPriceList.removeAt(i);

        removeData = false;
        setState(() {});
        setState(() {});
        //    cancelLeave(id);
        Navigator.pop(context);
      },
    );
    Widget cancelButton = TextButton(
      child: Text("No",style: TextStyle(color: ColorConstraint.appPrimaryColor),),
      onPressed: () {
        Navigator.pop(context);
      },
    );

    AlertDialog alert = AlertDialog(
      backgroundColor: ColorConstraint.appSecondaryColor,
      title: Text("Remove",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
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
}
