import 'dart:io';

import 'package:flutter/material.dart';
import 'package:product_delivery_app/widgets/network_error_screen.dart';


class NetworkUtil {
  Future<bool> isConnected(BuildContext context, Function onRetry) async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      } else {
        await Navigator.of(context).push(MaterialPageRoute(
            builder: (context) =>
                const NetworkErrorScreen(title: "No internet")));
        // onRetry();
        return true;
      }
    } on SocketException catch (_) {
      await Navigator.of(context).push(MaterialPageRoute(
          builder: (context) =>
              const NetworkErrorScreen(title: "No internet")));
      // onRetry();
      return true;
    }
  }

  Future<bool> isCheckConnected() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      } else {
        // onRetry();
        return false;
      }
    } on SocketException catch (_) {
      // onRetry();
      return false;
    }
  }
}
