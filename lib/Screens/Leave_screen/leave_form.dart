import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/list_of_leave_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_button.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';
import 'package:product_delivery_app/widgets/textfield_maxline.dart';

class LeaveForm extends StatefulWidget {
  String pageRedirect='';
  String? leaveId;
  ListOfLeave? listOfLeave;
  int? dataIndex;
   LeaveForm({super.key,required this.pageRedirect,this.leaveId,this.listOfLeave,this.dataIndex});

  @override
  State<LeaveForm> createState() => _LeaveFormState();
}

class _LeaveFormState extends State<LeaveForm> {
  TextEditingController startDate = TextEditingController();
  TextEditingController endDate = TextEditingController();
  TextEditingController reason = TextEditingController();

  bool isLoading = true;



  @override
  void initState() {


    if('Edit'==widget.pageRedirect) {
      startDate.text = widget.listOfLeave!.data![widget.dataIndex!].startDate ?? '';
      endDate.text = widget.listOfLeave!.data![widget.dataIndex!].endDate ?? '';
      reason.text = widget.listOfLeave!.data![widget.dataIndex!].reason ?? '';
    }


    // TODO: implement initState
    super.initState();
  }



  Future<void> leaveForm() async {
    setState(() {
      isLoading = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.addLeave,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'start_date': startDate.text,
        'end_date': endDate.text,
        'reason': reason.text,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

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
    print(response);
  }



  Future<void> editLeave() async {
    setState(() {
      isLoading = false;
    });
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.editLeave,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'start_date': startDate.text,
        'end_date': endDate.text,
        'reason': reason.text,
        'leave_id':widget.leaveId,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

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
    print(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Container(

            decoration: const BoxDecoration(color: ColorConstraint.appSecondaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: CustomAppBar2('Edit'!=widget.pageRedirect?StringConstrains.leaveForm:'EDIT LEAVE', context),
                ),
                Padding(
                  padding: EdgeInsets.all(10.0),
                  child: TextField(
                    controller: startDate,
                    readOnly: true,
                    onTap: () async {
                      print(DateTime.now());

                      DateTime? pickedDate = await showDatePicker(
                        context: context,

                        initialDate: DateTime.now(), //get today's date
                        firstDate: DateTime(1901), //DateTime.now() - not to allow to choose before today.
                        lastDate: DateTime(2101),
                      );
                      if (pickedDate != null) {
                        print(pickedDate); //get the picked date in the format => 2022-07-04 00:00:00.000
                        String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate); // format date in required form here we use yyyy-MM-dd that means time is removed
                        print(formattedDate); //formatted date output using intl package =>  2022-07-04
                        //You can format date as per your need

                        //endDate = formattedDate;

                        setState(() {
                          startDate.text = formattedDate; //set foratted date to TextField value.
                        });
                      } else {
                        print("Date is not selected");
                      }
                    },
                    decoration: InputDecoration(
                      border: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(15.0)),
                      labelStyle: TextStyle(color: Colors.grey),
                      fillColor: ColorConstraint.listCardColor,
                      filled: true,
                      labelText: 'Start Date',
                      suffixIcon: Icon(
                        Icons.calendar_month,
                        color: Colors.black45,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10.0),
                  child: TextField(
                      controller: endDate,
                      decoration: InputDecoration(
                        border: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(15.0)),
                        labelStyle: TextStyle(color: ColorConstraint.primarygrey),
                        fillColor: ColorConstraint.listCardColor,
                        filled: true,
                        labelText: 'End Date',
                        suffixIcon: Icon(
                          Icons.calendar_month,
                          color: Colors.black45,
                        ),
                      ),
                      readOnly: true,
                      onTap:startDate.text==""?(){
                        displayToast('Please select starting date ');
                      }:  () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,

                          initialDate:  startDate.text!=''?DateTime.parse(startDate.text):DateTime.now(), //get today's date
                          firstDate: startDate.text!=''?DateTime.parse(startDate.text) :DateTime.now(), //DateTime.now() - not to allow to choose before today.
                          lastDate: DateTime(2101),
                        );
                        if (pickedDate != null) {
                          print(pickedDate); //get the picked date in the format => 2022-07-04 00:00:00.000
                          String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate); // format date in required form here we use yyyy-MM-dd that means time is removed
                          print(formattedDate); //formatted date output using intl package =>  2022-07-04
                          //You can format date as per your need

                          //endDate = formattedDate;

                          setState(() {
                            endDate.text = formattedDate; //set foratted date to TextField value.
                          });
                        } else {
                          print("Date is not selected");
                        }
                      }),
                ),
                Padding(
                  padding: EdgeInsets.all(15.0),
                  child:TextFieldMaxLine(hintText: StringConstrains.reason,maxLine: 7,controller: reason,hintColor:ColorConstraint.primarygrey,onTap: (){},onChange: (val){}),

                ),



                SizedBox(height: 15,),


        isLoading  ?Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
                  child: AppButton(
                      text: 'Edit'!=widget.pageRedirect? 'Apply Leave':"Update",
                      onTap: isLoading
                          ? 'Edit'!=widget.pageRedirect ?() {

                        if(startDate.text==''){
                          displayToast('Please select starting date');
                        }else if(endDate.text=='') {
                          displayToast('Please select ending date');

                        }else if(reason.text=='')
                          {
                            displayToast('Please Enter reason');

                          }

                        else{
                          leaveForm();
                        }


                      }:(){editLeave();}
                          : null,
                      redius: const BorderRadius.all(Radius.circular(30)),
                      fontFamily: 'Poppins-Regular',
                      buttonColor: ColorConstraint.appPrimaryColor),
                ):const CircularProgressIndicator(
          color: ColorConstraint.black76,
        ),

              const SizedBox(height: 500),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
