import 'dart:async';

import 'package:apps/BlankScreen.dart';
import 'package:apps/Views/Admin%20Dashboard/AdminDashboard.dart';
import 'package:apps/Views/User%20Dashboard/UserDashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Views/Login Screen/WelcomeScreen.dart';
import 'myColors.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    //_checkUserSession();
    Timer(Duration(seconds: 3), ()=> Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (context)=>Welcomescreen())));

  }

  Future<void> _checkUserSession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('user_uuid');
    String? adminId = prefs.getString('admin_uuid');

    if (userId != null) {
      print("User already logged in with UUID: $userId");

      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Userdashboard()));
    }else if (adminId != null) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Admindashboard()));
    } else {
      Timer(Duration(seconds: 3), ()=> Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context)=>Welcomescreen())));

    }
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: MyColors.grey_white,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: MyColors.grey_white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));

    return SafeArea(
        child: Scaffold(
          backgroundColor: MyColors.grey_white,

          body: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            children: [


              Image.asset(
                "assets/logo.png",
                height: 100,
                width: 100,
                fit: BoxFit.cover, // ensures the image fills the circle nicely
              ),

              SizedBox(height: 20.h,),

              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 15.w),
                child: Center(
                  child: Text('app_full_name'.tr,
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 15.sp,
                      color: MyColors.text_color_main,

                    ),),
                ),
              ),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.w),
                child: Center(
                  child: Text('app_dialogue'.tr,
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 8.sp,
                      color: MyColors.text_color_sub,


                    ),
                    textAlign: TextAlign.center,

                  ),
                ),
              ),

              SizedBox(height: 30.h,),

              SizedBox(

                child: CircularProgressIndicator(
                  color: MyColors.green,
                  strokeWidth: 5.r,
                ),
              )





            ],
          ),


        )

    );
  }
}
