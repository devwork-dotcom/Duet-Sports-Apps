import 'dart:io';

import 'package:apps/Custom%20Design/Service.dart';
import 'package:apps/Views/Login%20Screen/SignInUser.dart';
import 'package:apps/myColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'SignInScreenAdmin.dart';

class Welcomescreen extends StatefulWidget {
  const Welcomescreen({super.key});

  @override
  State<Welcomescreen> createState() => _WelcomescreenState();
}

class _WelcomescreenState extends State<Welcomescreen> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: MyColors.grey_white,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: MyColors.grey_white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
    return SafeArea(
        child: WillPopScope(
          onWillPop: () async{
            //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homecontrol()));
            exit(0);
          },
          child: Scaffold(
            backgroundColor: MyColors.background_color,
            body: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  SizedBox(height: 20.h,),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 15.w,vertical: 30.h),
                    child: Text('To be the center of excellence for quality education, research and innovation.',
                      style: TextStyle(
                          fontSize: 13.sp,
                          color: MyColors.text_color_sub),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  Image.asset("assets/logo.png",height: 150,width: 150,),
                  SizedBox(height: 10.h,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Welcome to",style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: MyColors.text_color_main
                      ),),
                      Text(" DUET Sports",style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: MyColors.red
                      ),),
                    ],
                  ),
                  Container(
                    color: MyColors.off_grey_white,
                    height: 1.h,
                  ),

                  SizedBox(height: 30.h,),
                  Text("SignIn as a",style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.normal,
                    color: MyColors.text_color_sub
                  ),),
                  SizedBox(
                    width: 100.w,
                    child: Padding(
                      padding:  EdgeInsets.all(3.0),
                      child: Container(
                        color: MyColors.off_grey_white,
                        height: 1.h,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h,),
                  
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Signinscreenadmin()));
                    },
                    child: Padding(
                      padding:  EdgeInsets.symmetric(vertical: 5.h),
                      child: CustomDesign.elevated_button("Admin"),
                    ),
                  ),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Signinuser()));
                    },
                    child: Padding(
                      padding:  EdgeInsets.symmetric(vertical: 5.h),
                      child: CustomDesign.elevated_button("Users"),
                    ),
                  ),


                ],
              ),
            ),
          ),
        ));
  }
}
