import 'package:apps/Model%20and%20API/UserModel.dart';
import 'package:apps/Views/User%20Dashboard/UserDashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Model and API/UserInfoAPIServices.dart';
import '../../myColors.dart';

class Userprofile extends StatefulWidget {
  const Userprofile({super.key});

  @override
  State<Userprofile> createState() => _UserprofileState();
}

class _UserprofileState extends State<Userprofile> {
  bool _isLoading = true;
  UserModel? _userInfoModel;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchProfileData();
    });
  }

  Future<void> _fetchProfileData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? userId = preferences.getString('user_uuid');

    if (userId != null) {
      _userInfoModel = await UserInfoApiServices().getUserByUUID(userId);
    } else {
      throw Exception("No user ID found in SharedPreferences");
    }

    setState(() {
      _isLoading = false;
    });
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
        child: WillPopScope(
          onWillPop: () async{
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Userdashboard()));
            return true;
          },
          child: Scaffold(
            backgroundColor: MyColors.background_color,
            body: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child:_userInfoModel == null ?
              CircularProgressIndicator()
              :Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  SizedBox(height: 30.h,),
                  Center(child: Image.asset("assets/logo.png",height: 150,width: 150,)),
                  Container(
                    color: MyColors.off_grey_white,
                    height: 1,
                  ),
                  SizedBox(height: 10.h,),
                  Center(child: Text(_userInfoModel!.name,style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),)),
                  Center(child: Text(_userInfoModel!.phone,style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),)),
                  Center(child: Text(_userInfoModel!.department,style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),)),
                ],
              ),
            ),
          ),
        ));
  }
}