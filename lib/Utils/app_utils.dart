import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';


saveToken(String token, String id) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString(StringConstrains.token, token);
  prefs.setString(StringConstrains.id, id);
}


saveCheckInStatus(bool status) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setBool('checkInStatus', status);
}

Future<bool?> getcheckInStatus() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? checkInStatus = prefs.getBool('checkInStatus');


  return checkInStatus;
}


Future<String> getToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString(StringConstrains.token);
  String? id = prefs.getString(StringConstrains.id);
  if (token != null) {
    return token;
  } else {
    return '';
  }
}



savePermission(bool permission) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setBool(StringConstrains.checkPermission, permission);

}


Future<bool> getSavePermission() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? permission = prefs.getBool(StringConstrains.checkPermission);
  if (permission != null) {
   // return permission;
    return permission;
  } else {
    return false;
  }
}



dynamic getHeaderWithToken(String token) {
  final Map<String, String> headerReq = <String, String>{};

  headerReq['Authorization'] = 'Bearer ' + token;
  return headerReq;
}


String dateformate(String date) {
  DateTime datetemp;
  datetemp = DateTime.parse(date);
  print(DateFormat('dd-MMM-yyyy').format(datetemp));

  return DateFormat('MMM d, EEEE').format(datetemp);
}

String eeDDMMMYYYY(String date) {
  DateTime datetemp;
  datetemp = DateTime.parse(date);
  print(DateFormat('dd-MMM-yyyy').format(datetemp));

  return DateFormat('E, d MMM yyyy').format(datetemp);
}


String dMMMMyyy(String date) {
  DateTime datetemp;
  datetemp = DateTime.parse(date);
  print(DateFormat('dd-MMM-yyyy').format(datetemp));

  return DateFormat('dd MMMM yyyy').format(datetemp);
}


String dMMMyyy(String date) {
  DateTime datetemp;
  datetemp = DateTime.parse(date);
  print(DateFormat('dd-MMM-yyyy').format(datetemp));

  return DateFormat('dd MMM yyyy').format(datetemp);
}


String timeGet(String date) {
  DateTime datetemp;
  datetemp = DateTime.parse(date);


  return DateFormat('hh:mm').format(datetemp) ?? '';
}


