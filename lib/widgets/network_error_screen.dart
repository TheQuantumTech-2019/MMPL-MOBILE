import 'dart:io';

import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';


class NetworkErrorScreen extends StatelessWidget {
  const NetworkErrorScreen({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: ColorConstraint.appPrimaryColor,
            title: Text(title),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () async {
                try {
                  final result = await InternetAddress.lookup('example.com');
                  if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
                    Navigator.of(context).pop();
                  }
                } on SocketException catch (_) {}
              },
            ),
          ),
          body: Container(
            color: Colors.white,
            child: Center(
              child: Column(
                children: [
                  const SizedBox(
                    height: 75,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Image.asset('assets/images/no_network.png'),
                  ),
                  const Text('No Internet ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Colors.white),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        final result =
                            await InternetAddress.lookup('example.com');
                        if (result.isNotEmpty &&
                            result[0].rawAddress.isNotEmpty) {
                          Navigator.of(context).pop();
                        }
                      } on SocketException catch (_) {}
                    },
                    child: const Padding(
                      padding: EdgeInsets.only(
                          top: 8, bottom: 8, left: 40, right: 40),
                      child: Text(
                        'Retry',
                        style: TextStyle(
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Colors.white),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: ColorConstraint.appPrimaryColor,
                        side: const BorderSide(
                            width: 2, color: ColorConstraint.btnColor),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                  ),
                ],
              ),
            ),
          ),
        ),
        onWillPop: () async => false);
  }
}
