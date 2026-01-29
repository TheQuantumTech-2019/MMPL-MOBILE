import 'package:flutter/material.dart';
import 'package:product_delivery_app/Screens/auth_screen/login_screen.dart';

import 'package:flutter_downloader/flutter_downloader.dart';





Future<void> main() async  {

  WidgetsFlutterBinding.ensureInitialized();


  // Plugin must be initialized before using
  await FlutterDownloader.initialize(
      debug: true, // optional: set to false to disable printing logs to console (default: true)
      ignoreSsl: true // option: set to false to disable working with http links (default: false)
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0), child: child ?? Container());
      },

      debugShowCheckedModeBanner: false,
      title: 'Mmpl',
     home: LoginScreen(),


    );
  }
}




