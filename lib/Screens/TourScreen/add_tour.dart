import 'dart:io';

import 'package:dio/dio.dart' as m;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/Utils/image_helper.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/get_tour_and_date.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/app_dropdown.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';
import 'package:product_delivery_app/widgets/textfield_maxline.dart';

class Tour extends StatefulWidget {
  const Tour({super.key});

  @override
  State<Tour> createState() => _TourState();
}

class _TourState extends State<Tour> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TourItemAndDateModel tourItemAndDateModel = TourItemAndDateModel();

  bool isValidation = false;
  int selectedIndex = 0;

  File selectedDocument = File("");
  List<File> selectedDocumentList = [File('')];
  List selectedDocumentListPath = [''];

  List<String> tourItem = [];
  String selectedValue = '';
  List selectedValueList = [''];

  bool isLoading = true;
  bool isLoadingScreen = true;
  int addMore = 1;

  TextEditingController amount = TextEditingController();
  List<TextEditingController> amountList = [TextEditingController()];

  TextEditingController date = TextEditingController();
  List<TextEditingController> dateList = [TextEditingController()];
  List<TextEditingController> expensePlace = [TextEditingController()];

  DateTime firstDate = DateTime.now().subtract(Duration(days: 3));

  @override
  void initState() {
    print(DateTime.now());

    dateList[0].text = DateFormat('yyyy-MM-dd').format(DateTime.now());

    print(firstDate);

    getDateAndList();

    // TODO: implement initState
    super.initState();
  }

  Future<void> addImage(File image) async {
    var response = await NetworkService().postFormDataImage(
      context: context,
      url: ApiConstant.uploadTourExpenseImage,
      header: getHeaderWithToken(await getToken()),
      urlBody: {'uploadImg': await m.MultipartFile.fromFile(image.path)},
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print(response);
      //displayToast(response['message']);

      print(response['data']);
      selectedDocumentListPath[selectedIndex] = response['data'];

      //  Navigator.pop(context);
      setState(() {});
    } else {
      displayToast(response['message']);
    }

    print('object');
    print(response);
  }

  Future<File?> selectImageFromGallery(BuildContext context) async {
    final pickedFile = await ImageHelper.pickImageFromGallery(context: context, title: 'Image');
    if (pickedFile != null) {
      //selectedDocument = pickedFile;
      selectedDocumentList[selectedIndex] = pickedFile;
      addImage(selectedDocumentList[selectedIndex]);
      setState(() {});
    }
    return null;
  }

  Future<void> addTour() async {
    setState(() {
      isLoading = false;
    });

    try {
      var response = await NetworkService().postRequest(
        context: context,
        url: ApiConstant.addTour,
        header: getHeaderWithToken(await getToken()),
        urlBody: {
          "tour": [
            for (int i = 0; i < selectedValueList.length; i++)
              {'title': selectedValueList[i], 'amount': amountList[i].text, 'date': dateList[i].text, 'tour_place': expensePlace[i].text, 'invoice': selectedDocumentListPath[i]},
          ]
        },
        //   urlBody: {'user_id': userName.text, 'password': password.text},
      );
      print("response data ${response}");

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        print(response);
       displayToast(response['message']);
        Navigator.pop(context);
        setState(() {});
      } else {
        displayToast(response['message']);
      }
      setState(() {
        isLoading = true;
      });
      print('object');
    } on Exception catch (e) {
      print(e);
    }
    // print(response);
  }

  Future<void> getDateAndList() async {
    setState(() {
      isLoadingScreen = false;
    });
    try {
      var response = await NetworkService().getApiCall(
        context: context,
        url: ApiConstant.getTourItemAndDate,
        header: getHeaderWithToken(await getToken()),
      );

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        tourItemAndDateModel = TourItemAndDateModel.fromJson(response);

        for (int i = 0; i < tourItemAndDateModel.data!.tourType!.length; i++) {
          tourItem.add(tourItemAndDateModel.data!.tourType![i].itemName!);
        }

        firstDate = DateTime.now().subtract(Duration(days: int.parse(tourItemAndDateModel.data!.tourDate!)));

        setState(() {});
      }
      print(response);
    } on Exception catch (e) {
      // TODO`
      isLoadingScreen = true;
      setState(() {});
    }
    isLoadingScreen = true;
    setState(() {});
  }

  _submitForm() {
    setState(() {
      isValidation = true;
    });

    if (_formKey.currentState!.validate() && !selectedValueList.contains('') && selectedDocumentList.any((element) => element.path.trim().isNotEmpty)) {
      addTour();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: isLoadingScreen
          ? SingleChildScrollView(
              //  physics: NeverScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Container(
                  decoration: const BoxDecoration(color: ColorConstraint.btnColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20.0),
                          child: CustomAppBar2(StringConstrains.tourCap, context),
                        ),
                        for (int i = 0; i < addMore; i++)
                          Padding(
                            padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    AppText(text: 'Expense ${i + 1}', size: 15, fontFamily: 'Poppins-Medium'),
                                    Spacer(),
                                    i != 0
                                        ? InkWell(
                                            onTap: () {
                                              if (addMore == 1) {
                                                selectedDocumentList = [File('')];
                                                selectedDocumentListPath = [''];
                                                selectedValueList = [''];

                                                amountList = [TextEditingController()];
                                                dateList = [TextEditingController()];
                                                expensePlace = [TextEditingController()];

                                                setState(() {});
                                              } else {
                                                isValidation = false;
                                                addMore--;
                                                dateList.removeAt(i);
                                                expensePlace.removeAt(i);
                                                amountList.removeAt(i);
                                                selectedValueList.removeAt(i);
                                                selectedDocumentList.removeAt(i);
                                                selectedDocumentListPath.removeAt(i);
                                                setState(() {});
                                              }
                                            },
                                            child: const Image(image: AssetImage(ImagesConstrains.deleteIcon), width: 15, height: 17))
                                        : SizedBox(),
                                    SizedBox(
                                      width: 8,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                AppDropDown(
                                    onChange: (newValue) {
                                      selectedValueList[i] = newValue;
                                      setState(() {});
                                    },
                                    listItem: tourItem.toList(),
                                    selectedItem: selectedValueList[i].toString(),
                                    hintText: StringConstrains.petrol,
                                    isBorder: false,
                                    hintColor: ColorConstraint.black38),
                                isValidation && selectedValueList[i] == ''
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                                        child: AppText(text: 'Select title', size: 11, txtColor: ColorConstraint.redError, fontWeight: FontWeight.w500),
                                      )
                                    : SizedBox(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: TextFormField(
                                    controller: amountList[i],
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(
                                          r'^[0-9]*[.]?[0-9]*',
                                        ),
                                      ),
                                    ],
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Enter amount';
                                      }

                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      border: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(12.0)),
                                      labelStyle: const TextStyle(color: ColorConstraint.black38),
                                      fillColor: ColorConstraint.listCardColor,
                                      filled: true,
                                      hintText: 'Enter Amount',
                                      hintStyle: TextStyle(
                                        fontFamily: 'Poppins-Regular',
                                      ),
                                      suffixIcon: Container(
                                        margin: const EdgeInsets.only(top: 10, bottom: 10),
                                        decoration: const BoxDecoration(
                                          border: Border(left: BorderSide(color: ColorConstraint.rsIcon)),
                                        ),
                                        child: const Icon(
                                          Icons.currency_rupee,
                                          color: ColorConstraint.rsIcon,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                TextFieldMaxLine(
                                    controller: dateList[i],
                                    onTap: () async {
                                      DateTime? pickedDate = await showDatePicker(
                                        context: context,

                                        initialDate: DateTime.now(), //get today's date
                                        firstDate: firstDate, //DateTime.now() - not to allow to choose before today.
                                        lastDate: DateTime.now(),
                                      );
                                      if (pickedDate != null) {
                                        print(pickedDate); //get the picked date in the format => 2022-07-04 00:00:00.000
                                        String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate); // format date in required form here we use yyyy-MM-dd that means time is removed
                                        print(formattedDate); //formatted date output using intl package =>  2022-07-04
                                        //You can format date as per your need

                                        //endDate = formattedDate;

                                        setState(() {
                                          dateList[i].text = formattedDate; //set foratted date to TextField value.
                                        });
                                      } else {
                                        print("Date is not selected");
                                      }
                                    },
                                    readOnly: true,
                                    maxLine: 1,
                                    hintText: StringConstrains.date,
                                    hintColor: ColorConstraint.primarygrey,
                                    suffixIcon: const Icon(
                                      Icons.calendar_month,
                                      color: Colors.black45,
                                    )),
                                SizedBox(
                                  height: 10,
                                ),
                                TextFieldMaxLine(hintText: 'Expense Place', maxLine: 6, controller: expensePlace[i], errorMsg: 'Please select expense place'),
                                const SizedBox(height: 25),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = i;
                                    });
                                    selectImageFromGallery(context);
                                  },
                                  child: Container(
                                    height: 180,
                                    width: double.infinity,
                                    decoration: const BoxDecoration(
                                        color: ColorConstraint.listCardColor,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(12),
                                        )),
                                    child: selectedDocumentList[i].path.isEmpty
                                        ? const Center(
                                            child: Image(height: 90, width: 90, image: AssetImage(ImagesConstrains.uploadteImage)),
                                          )
                                        : Image.file(
                                            selectedDocumentList[i],
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                                isValidation && selectedDocumentList[i].path.isEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                                        child: AppText(text: 'Select image', size: 11, txtColor: ColorConstraint.redError, fontWeight: FontWeight.w500),
                                      )
                                    : SizedBox(),
                              ],
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.only(right: 20, top: 10, bottom: 35),
                          child: Row(
                            children: [
                              const Spacer(),
                              SizedBox(
                                width: 120,
                                height: 35,
                                child: AppButton(
                                    text: 'Add Expanse',
                                    size: 16,
                                    redius: BorderRadius.circular(30),
                                    txtColor: ColorConstraint.primaryblack,
                                    buttonColor: ColorConstraint.btnColor,
                                    border: Border.all(color: ColorConstraint.appPrimaryColor),
                                    onTap: () {
                                      setState(() {
                                        isValidation = false;
                                        dateList.add(TextEditingController());
                                        expensePlace.add(TextEditingController());
                                        amountList.add(TextEditingController());
                                        selectedValueList.add('');
                                        selectedDocumentList.add(File(''));
                                        selectedDocumentListPath.add('');

                                        dateList.last.text = DateFormat('yyyy-MM-dd').format(DateTime.now());

                                        addMore++;
                                      });

                                      //  onTap();
                                    }),
                              ),
                            ],
                          ),
                        ),
                        isLoading
                            ? Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 30),
                                child: AppButton(
                                  onTap: () async {
                                    /* if (selectedValueList.contains('')) {
                                     */ /* dateList.add(TextEditingController());
                                      amountList.add(TextEditingController());
                                      selectedValueList.add('');
                                      selectedDocumentList.add(File(''));*/ /*

                                      displayToast('Please select title');

                                    }else if(amountList.any((element) => element.text.trim().isEmpty)){
                                      displayToast('Please enter amount');
                                    }
                                    else if(dateList.any((element) => element.text.trim().isEmpty)){
                                      displayToast('Please select date');
                                    } else if(expensePlace.any((element) => element.text.trim().isEmpty)){
                                      displayToast('Please select expense place');
                                    }
                                    else if(selectedDocumentList.any((element) => element.path.trim().isEmpty)){
                                      displayToast('Please select Image');
                                    }
                                    else {
*/

                                    await _submitForm();

                                    print('objectsfdf');
                                    //  }
                                  },
                                  text: StringConstrains.save,
                                  size: 20,
                                  fontFamily: 'Poppins-Regular',
                                  txtColor: ColorConstraint.primarywhite,
                                  buttonColor: ColorConstraint.appPrimaryColor,
                                  redius: const BorderRadius.all(Radius.circular(30)),
                                ),
                              )
                            : Center(
                                child: CircularProgressIndicator(
                                  color: ColorConstraint.black76,
                                ),
                              ),
                        const SizedBox(
                          height: 150,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : circularProgressLoader(),
    );
  }
}
