import 'package:fluttertoast/fluttertoast.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';

void displayToast(String displayMsg) {
  Fluttertoast.showToast(
      backgroundColor: ColorConstraint.primaryblack,
      msg: displayMsg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      //timeInSecForIosWeb: 1,
      fontSize: 16.0);
}