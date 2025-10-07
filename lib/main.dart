import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:untitled/aboutus_page.dart';
import 'package:untitled/favourite_page.dart';
import 'package:untitled/helpsupport_page.dart';
import 'package:untitled/home_page.dart';
import 'package:untitled/details_page.dart';
import 'package:untitled/homeX_page.dart';
import 'package:untitled/login_page.dart';
import 'package:untitled/privacypolicy_page.dart';
import 'package:untitled/profile_page.dart';
import 'package:untitled/registration_page.dart';
import 'package:untitled/home_page.dart';
import 'package:untitled/share_screen.dart';
import 'package:untitled/splash_screen_page.dart';
import 'package:untitled/view/Apiscreen.dart';
import 'package:untitled/model/PostModel_2.dart';
import 'package:untitled/services/api_service.dart';
import 'package:untitled/view/widgets/bottom_nav_bar.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  SplashScreen(),
      // routes: {
      //   '/favourite_page': (context) => favourite_page(),
      // },
    );
  }
}