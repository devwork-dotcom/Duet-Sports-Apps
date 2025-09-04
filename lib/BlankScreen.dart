import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import 'myColors.dart';

class Blankscreen extends StatefulWidget {
  const Blankscreen({super.key});

  @override
  State<Blankscreen> createState() => _BlankscreenState();
}

class _BlankscreenState extends State<Blankscreen> {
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
            return true;
          },
          child: Scaffold(
            backgroundColor: MyColors.background_color,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Center(child: Text('Blank',style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),))
              ],
            ),
          ),
        ));
  }
}
