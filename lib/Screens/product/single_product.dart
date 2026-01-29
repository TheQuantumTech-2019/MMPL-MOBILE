import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/mycartlist_model.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class SingleProduct extends StatefulWidget {

  int index=0;
  String id='';
 // MyCartList myCartList;
   SingleProduct({super.key,required this.id,required this.index,});

  @override
  State<SingleProduct> createState() => _SingleProductState();
}

class _SingleProductState extends State<SingleProduct> {
  CarouselController controller = CarouselController();

  MyCartList myCartList = MyCartList();


  int imageindex=0;
  bool isLoading=true;
  bool isPlace=true;

  int qty=0;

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
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      myCartList = MyCartList.fromJson(response);


      qty=myCartList.data![widget.index].qty! ?? 0;

    }
    print(response);

    isLoading = true;
    setState(() {});
  }



  Future<void> updateQty(int qty1) async {
    setState(() {
      isPlace = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.updateQty,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'cart_id':myCartList.data?[widget.index].id,
        'qty': qty1,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      //displayToast(response['message']);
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
        body: isLoading? Stack(children: [
          Column(children: [
            Padding(
              padding: const EdgeInsets.only(top: 35.0, left: 10),
              child: Row(children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, size: 35)),
                const Spacer(),
                AppText(text: StringConstrains.singleproductCaptial, size: 20, fontFamily: 'Poppins-Bold'),
                const Spacer(flex: 2)
              ]),
            ),
            //  SizedBox(height: 50),
            CarouselSlider(
              options: CarouselOptions(
                height: 150.0,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: false,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.6,
                scrollDirection: Axis.horizontal,

                onPageChanged:(index, reason) {
                  imageindex=index;
                  print(index);
                  setState(() {

                  });
                },
              ),
              items: [1, 2, 3, 4, 5].map((i) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(ImagesConstrains.carLargeImage))),
                    );
                  },
                );
              }).toList(),
            ),
            // SizedBox(height: 8),
            DotsIndicator(
                dotsCount: 5,
                position: imageindex.toDouble(),
                decorator: const DotsDecorator(
                    color: ColorConstraint.black54, // Inactive color
                      size: Size.square(8),
                    activeSize: Size.square(8),

                    activeColor: ColorConstraint.primarywhite))

          ]),
          Padding(
              padding: const EdgeInsets.only(top: 270),
              child: SizedBox(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 22.0),
                      child: Container(
                          height: double.infinity,
                          width: double.infinity,
                          decoration: const BoxDecoration(borderRadius: BorderRadius.only(topRight: Radius.circular(50), topLeft: Radius.circular(50)), color: ColorConstraint.appSecondaryColor),
                          child: SingleChildScrollView(
                              child: Padding(
                                  padding: const EdgeInsets.only(left: 40, top: 40, right: 30),
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    AppText(text: '${myCartList.data?[widget.index].productName}', size: 20, fontFamily: 'Poppins-Bold'),
                                    const SizedBox(height: 10),
                                    AppText(text: '\$${myCartList.data?[widget.index].productPrice}', size: 20, fontFamily: 'Poppins-Bold'),
                                    const SizedBox(height: 10),
                                    Row(children: [
                                      AppText(text: StringConstrains.quantity, txtColor: ColorConstraint.black76, fontFamily: 'Poppins-Bold', size: 15),
                                      const SizedBox(width: 10),
                                      Container(

                                          decoration: const BoxDecoration(color: ColorConstraint.black76, borderRadius: BorderRadius.all(Radius.circular(50))),
                                          child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 10),
                                              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                InkWell(
                                                  onTap: (){
                                                   qty>1 ?qty--:'';
                                                   updateQty(qty);
                                                    setState(() {

                                                    });
                                                  },
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(right:14,left: 2),
                                                    child: AppText(text: '-', size: 15, txtColor: ColorConstraint.primarywhite, fontFamily: 'Poppins-Bold'),
                                                  ),
                                                ),
                                                AppText(text: qty.toString(), size: 15, txtColor: ColorConstraint.primarywhite, fontFamily: 'Poppins-Bold'),
                                                InkWell(
                                                  onTap: (){
                                                    qty++;
                                                    updateQty(qty);
                                                    setState(() {

                                                    });
                                                  },
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left:15,right: 2),
                                                    child: AppText(text: '+', size: 15, txtColor: ColorConstraint.primarywhite, fontFamily: 'Poppins-Bold'),
                                                  ),
                                                ),
                                              ])))
                                    ]),
                                    const SizedBox(height: 10),
                                    AppText(text: StringConstrains.description, txtColor: ColorConstraint.black76, size: 15, fontFamily: 'Poppins-Bold'),
                                    const SizedBox(height: 10),
                                    AppText(
                                        text:
                                            '${myCartList.data?[widget.index].narration??''}',
                                        size: 12,
                                        fontFamily: 'Poppins-Regular'),
                                    SizedBox(
                                      height: 10,
                                    ),

                                  ])))),
                    ),
                    Align(
                        alignment: Alignment.topCenter,
                        child: CircleAvatar(backgroundColor: ColorConstraint.primarywhite, child: Icon(Icons.arrow_upward, size: 30, color: ColorConstraint.primaryblack)))
                  ],
                ),
              )),
        ]):circularProgressLoader(),
    );
  }
}
