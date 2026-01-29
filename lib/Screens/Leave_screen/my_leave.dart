import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/Leave_screen/leave_form.dart';
import 'package:product_delivery_app/Utils/app_utils.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/data/remote/api_constant.dart';
import 'package:product_delivery_app/data/remote/network.dart';
import 'package:product_delivery_app/model/list_of_leave_model.dart';
import 'package:product_delivery_app/widgets/app_bar.dart';
import 'package:product_delivery_app/widgets/app_text.dart';
import 'package:product_delivery_app/widgets/app_widget.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class Myleave extends StatefulWidget {
  const Myleave({super.key});

  @override
  State<Myleave> createState() => _MyleaveState();
}

class _MyleaveState extends State<Myleave> {
  ListOfLeave listOfLeave = ListOfLeave();
  bool isLoading = true;

  @override
  void initState() {
    leaveList();
    super.initState();
  }

  Future<void> leaveList() async {
    isLoading = false;
    setState(() {});
    var response = await NetworkService().getApiCall(
      context: context,
      url: ApiConstant.getLeaveList,
      header: getHeaderWithToken(await getToken()),
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      listOfLeave = ListOfLeave.fromJson(response);

      setState(() {});
    }
    print(response);

    isLoading = true;
    setState(() {});
  }

  Future<void> cancelLeave(int id) async {
    var response = await NetworkService().postFormDataApiCall(
      context: context,
      url: ApiConstant.cancelLeave1,
      header: getHeaderWithToken(await getToken()),
      urlBody: {
        'leave_id': id,
      },
      //   urlBody: {'user_id': userName.text, 'password': password.text},
    );

    if (response['status_code'] == 200 || response['status_code'] == 201) {
      print(response);
      //displayToast(response['message']);
      leaveList();

      setState(() {});
    } else {
      displayToast(response['message']);
    }

    print('object');
    print(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: isLoading
            ? Container(
                decoration: BoxDecoration(color: ColorConstraint.appSecondaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
                child: Column(
                  children: [
                    CustomAppBarContainer(StringConstrains.MYLEAVE, context, () async {
                      await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LeaveForm(pageRedirect: 'AddLeave'),
                          ));
                      await leaveList();
                    }, ColorConstraint.homeCard, ImagesConstrains.plusBlack),
                    Padding(
                      padding: const EdgeInsets.only(left: 30.0, right: 30, top: 25),
                      child: Row(
                        children: [
                          AppText(text: 'Request', size: 18, fontFamily: 'Poppins-Medium'),
                          Spacer(),
                          AppText(text: 'Status', size: 18, fontFamily: 'Poppins-Medium'),
                        ],
                      ),
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            height: 5,
                            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF141515), width: 2))),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Container(
                            width: double.infinity,
                            height: 5,
                            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: ColorConstraint.black54))),
                          ),
                        ),
                      ],
                    ),
                    //Divider(color: ColorConstraint.black76),
                    listOfLeave.data!.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(top: 208.0),
                            child: AppText(
                              text: 'No leave',
                              size: 16,
                            ),
                          )
                        : Expanded(
                            child: RefreshIndicator(
                              onRefresh: () {
                                return Future.delayed(Duration(seconds: 1), () {
                                  leaveList();
                                });
                              },
                              child: ListView.builder(
                                padding: EdgeInsets.all(0),
                                shrinkWrap: true,
                                itemCount: listOfLeave.data!.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                      padding: EdgeInsets.only(left: 30, top: 20, right: 30),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                //Text("Tue, 21 Aug 2022",style: TextStyle(fontSize: 20,fontFamily: 'Poppins-Bold')),
                                                AppText(text: eeDDMMMYYYY(listOfLeave.data![index].startDate.toString()), size: 16, fontFamily: 'Poppins-Bold'),
                                                SizedBox(
                                                  height: 5,
                                                ),

                                                AppText(text: eeDDMMMYYYY(listOfLeave.data![index].endDate!), size: 16, fontFamily: 'Poppins-Bold'),
//                                  Text("Tue, 21 Aug 2022",style: TextStyle(fontSize: 20)),  SizedBox(height: 5,),

                                                AppText(
                                                  text: listOfLeave.data![index].reason!,
                                                  size: 14,
                                                ),
//                                  Text("Lorem Ipsum is simply dummy text of",style: TextStyle(fontSize: 10)),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Column(
                                            children: [
                                              AppText(
                                                text: listOfLeave.data![index].status == 0
                                                    ? 'Pending'
                                                    : listOfLeave.data![index].status == 1
                                                        ? 'Approved'
                                                        : listOfLeave.data![index].status == 3
                                                            ? 'Cancel'
                                                            : 'Declined',
                                                fontFamily: 'Poppins-Bold',
                                                txtColor: listOfLeave.data![index].status == 0
                                                    ? ColorConstraint.primaryblack
                                                    : listOfLeave.data![index].status == 1
                                                        ? ColorConstraint.primarygreen
                                                        : ColorConstraint.redHex,
                                                size: 15,
                                              ),
                                              const SizedBox(
                                                height: 10,
                                              ),
                                              listOfLeave.data![index].status == 0
                                                  ? Row(
                                                      children: [
                                                        InkWell(
                                                            onTap: () {
                                                              showAlertDialog(context, listOfLeave.data![index].id ?? 0);
                                                            },
                                                            child: /*const Image(image: AssetImage(ImagesConstrains.cancelLeaveIcon),height: 24,width: 24,)*/ Container(
                                                              decoration: const BoxDecoration(
                                                                borderRadius: BorderRadius.all(
                                                                  Radius.circular(2),
                                                                ),
                                                                color: ColorConstraint.homeCard,
                                                              ),
                                                              height: 24,
                                                              width: 24,
                                                              child: const Center(child: Icon(Icons.clear,size: 18,),),
                                                            )),
                                                        const SizedBox(
                                                          width: 12,
                                                        ),
                                                        InkWell(
                                                            onTap: () async {
                                                              await Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder: (context) =>
                                                                        LeaveForm(pageRedirect: 'Edit', leaveId: listOfLeave.data![index].id.toString(), listOfLeave: listOfLeave, dataIndex: index),
                                                                  ));
                                                              await leaveList();
                                                            },
                                                            child: Image(
                                                              image: AssetImage(ImagesConstrains.editLeaveIcon),
                                                              height: 24,
                                                              width: 24,
                                                            ))
                                                      ],
                                                    )
                                                  : SizedBox(),

                                              /* SizedBox(height: 30,child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: ColorConstraint.redHex,foregroundColor: ColorConstraint.primarywhite),onPressed: (){

                                                showAlertDialog(context,listOfLeave.data![index].id ?? 0);

                                              }, child: AppText(text: 'Cancel',size: 12,txtColor: ColorConstraint.primarywhite,))):SizedBox()

*/
                                            ],
                                          ),
                                        ],
                                      ));
                                },
                              ),
                            ),
                          ),
                  ],
                ))
            : circularProgressLoader(),
      ),
    );
  }

  showAlertDialog(BuildContext context, int id) {

    Widget okButton = TextButton(
      child: Text("Yes",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () async {
        cancelLeave(id);
        Navigator.pop(context);
      },
    );
    Widget cancelButton = TextButton(
      child: Text("No",style:TextStyle(color: ColorConstraint.appPrimaryColor)),
      onPressed: () {
        Navigator.pop(context);
      },
    );

    AlertDialog alert = AlertDialog(
      backgroundColor: ColorConstraint.appSecondaryColor,
      title: const Text("Cancel Leave"),
      content: const Text("Are you sure, do you want to cancel leave?"),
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
