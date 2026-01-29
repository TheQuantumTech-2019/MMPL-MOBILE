import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:product_delivery_app/Screens/auth_screen/login_screen.dart';
import 'package:product_delivery_app/Utils/network_util.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';
import 'package:shared_preferences/shared_preferences.dart';


class NetworkService {


  Future<dynamic> formDataApiCall({required BuildContext context, required String url, required Map<String, String> header, required Map<String, dynamic>? urlBody}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      formDataApiCall(context: context, url: url, urlBody: urlBody, header: header);
    });

    if (kDebugMode) {
      log(header.toString());
      log(jsonEncode(urlBody));
    }

    if (isConnected) {
      try {
        var dio = Dio();
        final response = await dio.post(url, data: FormData.fromMap(urlBody ?? {}), options: Options(headers: header));

        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        }
        else{
          displayToast(response.data['message']);
        }
      } on DioError catch (e) {
        if (e.response != null) {
          if (e.response!.data['message'] == "unauthenticated") {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.clear();
            //    authToken = "";
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
                    (Route<dynamic> route) => false);
          }
          if (e.response!.data['message'] == 'Mobile number is aleady registered.') {
            return 'Wrong';
          }
          //if(e.response!.data['subCode'].toString().toLowerCase().contains('undefined')){
print('object');
          try {
            String msg = e.response!.data['message']['message'];
            displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
          } catch (a) {
            displayToast(e.response!.data['message']);
          }
          return;
        }
      }
    }
  }
  Future<dynamic> postRequest({required BuildContext context, required String url, required Map<String, String> header, required Map<String, dynamic>? urlBody}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      postRequest(context: context, url: url, urlBody: urlBody, header: header);
    });

    if (kDebugMode) {
      log(header.toString());
      log(jsonEncode(urlBody));
    }

    if (isConnected) {
      try {
        var dio = Dio();
        final response = await dio.post(url, data: urlBody ?? {}, options: Options(headers: header));

        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        }
        else{
          displayToast(response.data['message']);
        }
      } on DioError catch (e) {
        if (e.response != null) {
          if (e.response!.data['message'] == "unauthenticated") {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.clear();
            //    authToken = "";
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
                    (Route<dynamic> route) => false);
          }
          if (e.response!.data['message'] == 'Mobile number is aleady registered.') {
            return 'Wrong';
          }
          //if(e.response!.data['subCode'].toString().toLowerCase().contains('undefined')){
print('object');
          try {
            String msg = e.response!.data['message']['message'];
            displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
          } catch (a) {
            displayToast(e.response!.data['message']);
          }
          return;
        }
      }
    }
  }



  Future<dynamic> postFormLocationDataApiCall({required BuildContext context, required String url, required Map<String, String> header, required Map<String, dynamic>? urlBody}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      formDataApiCall(context: context, url: url, urlBody: urlBody, header: header);
    });

    if (kDebugMode) {
      log(header.toString());
      log(jsonEncode(urlBody));
    }

    if (isConnected) {
      try {
        var dio = Dio();
        final response = await dio.post(url, data: FormData.fromMap(urlBody ?? {}), options: Options(headers: header));

        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        }
        else{
          displayToast(response.data['message']);
        }
      } on DioError catch (e) {
        if (e.response != null) {
          if (e.response!.data['message'] == "unauthenticated") {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.clear();
            //    authToken = "";
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
                    (Route<dynamic> route) => false);
          }
          if (e.response!.data['message'] == 'Mobile number is aleady registered.') {
            return 'Wrong';
          }
          //if(e.response!.data['subCode'].toString().toLowerCase().contains('undefined')){
          print('object');
          try {
            String msg = e.response!.data['message']['message'];
            displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
          } catch (a) {
            displayToast(e.response!.data['message']);
          }
          return;
        }
      }
    }
  }



  Future<dynamic> postFormDataApiCall({required BuildContext context, required String url, required Map<String, String> header, required Map<String, dynamic>? urlBody}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      formDataApiCall(context: context, url: url, urlBody: urlBody, header: header);
    });

    if (kDebugMode) {
      log(header.toString());
      log(jsonEncode(urlBody));
    }

    if (isConnected) {
      try {
        var dio = Dio();
        final response = await dio.post(url, data: FormData.fromMap(urlBody ?? {}), options: Options(headers: header));

        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        }
        else{
          displayToast(response.data['message']);
        }
      } on DioError catch (e) {
        if (e.response != null) {
          if (e.response!.data['message'] == "unauthenticated") {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.clear();
            //    authToken = "";
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
                    (Route<dynamic> route) => false);
          }
          if (e.response!.data['message'] == 'Mobile number is aleady registered.') {
            return 'Wrong';
          }
          //if(e.response!.data['subCode'].toString().toLowerCase().contains('undefined')){
          print('object');
          try {
            String msg = e.response!.data['message']['message'];
            displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
          } catch (a) {
            displayToast(e.response!.data['message']);
          }
          return;
        }
      }
    }
  }





  Future<dynamic> postFormDataImage({required BuildContext context, required String url, required Map<String, String> header, required Map<String, dynamic>? urlBody}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      postFormDataImage(context: context, url: url, urlBody:urlBody, header: header);
    });

    if (kDebugMode) {
      log(header.toString());
   //   log(jsonEncode(urlBody));
    }

    if (isConnected) {
      try {
        var dio = Dio();
        final response = await dio.post(url, data: FormData.fromMap(urlBody ?? {}), options: Options(headers: header));

        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        }
        else{
          displayToast(response.data['message']);
        }
      } on DioError catch (e) {
        if (e.response != null) {
          if (e.response!.data['message'] == "unauthenticated") {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.clear();
            //    authToken = "";
            //     Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home(initIndex: 4)), ModalRoute.withName('/'));

            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
                    (Route<dynamic> route) => false);

          }
          if (e.response!.data['message'] == 'Mobile number is aleady registered.') {
            return 'Wrong';
          }
          //if(e.response!.data['subCode'].toString().toLowerCase().contains('undefined')){
          print('object');
          try {
            String msg = e.response!.data['message']['message'];
            displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
          } catch (a) {
            displayToast(e.response!.data['message']);
          }
          return;
        }
      }
    }
  }



  Future<dynamic> getApiCall({required BuildContext context, required String url, required Map<String, String> header,}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      getApiCall(context: context, url: url, header: header);
    });

    if (kDebugMode) {
      log(header.toString());
    }

    if (isConnected) {
      try {
        var dio = Dio();
        final response =  await dio.get(url, options: Options(headers: header));
        // var response=jsonDecode(response1.toString());
        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        }
        else{
          displayToast(response.data['message']);
        }
      } on DioError catch (e) {
        if (e.response != null) {
          if (e.response!.data['message']??'' == "unauthenticated") {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.clear();
            //    authToken = "";
            //     Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home(initIndex: 4)), ModalRoute.withName('/'));
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
                    (Route<dynamic> route) => false);
          }
          if (e.response!.data['message'] == 'Mobile number is aleady registered.') {
            return 'Wrong';
          }
          //if(e.response!.data['subCode'].toString().toLowerCase().contains('undefined')){
          print('object');
          log("error response:${e.response}");
          try {
            String msg = e.response!.data['message']['message'];
            displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
          }
          catch (a) {
            print(e);
            displayToast(e.response!.data['message']);
          }
          return;
        }
      }
    }
  }



  /*Future<dynamic> getApiCall({required BuildContext context, required String url, required Map<String, String> header}) async {
    bool isConnected = await NetworkUtil().isConnected(context, () {
      getApiCall(context: context,url: url, header: header);
    });
    String finalUrl = url;
    if (kDebugMode) {
      log(finalUrl);
      log(header.toString());
    }
    if (isConnected) {
      try {
        var dio = Dio();
        dio.interceptors.clear();
        dio.interceptors.add(InterceptorsWrapper(onError: (DioError e, handler) async {
          if (e.response != null) {
            *//*if (e.response!.data['message'] == "Token Expired") {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              prefs.clear();
              //    authToken = "";
              // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home(initIndex: 4)), ModalRoute.withName('/'));
            } else if (e.response!.data['code'] == 500) {
              // displayToast(e.response!.data['message']);

              return null;
            }
*//*            try {
              String msg = e.response!.data['message']['message'];
              displayToast(msg.isNotEmpty ? msg : e.response!.data['message']);
            } catch (a) {
  print(e);
            //  displayToast(e.response!.data['message']);
            }
            //displayToast(e.response!.data['message']);
            return null;
          }
        }));

        final response = await dio.get(finalUrl, options: Options(headers: header));
        if (kDebugMode) {
          log(response.data.toString());
        }
        if (response.statusCode == 200 || response.statusCode == 201) {
          return response.data;
        } else {
          return null;
        }
        *//*else {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => const ServerErrorScreen()));
          return response;
        }*//*
      } catch (e) {
        return null;
        //Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ServerErrorScreen()));
      }
    }
  }
*/}
