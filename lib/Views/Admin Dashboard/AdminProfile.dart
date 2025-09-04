import 'package:apps/Model%20and%20API/AdminInfoAPIServices.dart';
import 'package:apps/Model%20and%20API/AdminModel.dart';
import 'package:apps/Model%20and%20API/UserModel.dart';
import 'package:apps/Views/Admin%20Dashboard/AdminDashboard.dart';
import 'package:apps/myColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Adminprofile extends StatefulWidget {
  const Adminprofile({super.key});

  @override
  State<Adminprofile> createState() => _AdminprofileState();
}

class _AdminprofileState extends State<Adminprofile> {
  bool _isLoading = true;
  AdminModel? _adminInfoModel;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchProfileData();
    });
  }

  Future<void> _fetchProfileData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? userId = preferences.getString('admin_uuid');

    if (userId != null) {
      _adminInfoModel = await AdminInfoApiServices().getAdminByUUID(userId);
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
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Admindashboard()));
            return true;
          },
          child: Scaffold(
            backgroundColor: MyColors.background_color,
            body: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: _adminInfoModel == null ? CircularProgressIndicator()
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
                  Center(child: Text(_adminInfoModel!.name,style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),)),
                  Center(child: Text(_adminInfoModel!.phone,style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),)),
                  Center(child: Text(_adminInfoModel!.department,style: TextStyle(fontSize: 20.sp,color: MyColors.text_color_main),)),
                ],
              ),
            ),
          ),
        ));
  }
}