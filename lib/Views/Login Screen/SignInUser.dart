import 'package:apps/Custom%20Design/InformationList.dart';
import 'package:apps/Custom%20Design/Service.dart';
import 'package:apps/Model%20and%20API/UserInfoAPIServices.dart';
import 'package:apps/Model%20and%20API/UserModel.dart';
import 'package:apps/Views/User%20Dashboard/UserDashboard.dart';
import 'package:apps/myColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'WelcomeScreen.dart';

class Signinuser extends StatefulWidget {
  const Signinuser({super.key});

  @override
  State<Signinuser> createState() => _SigninuserState();
}

class _SigninuserState extends State<Signinuser> {

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneNoController = TextEditingController();

  String? selectedDepartment;

  @override
  void initState() {
    super.initState();
    _checkUserSession();


  }

  Future<void> _checkUserSession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? adminId = prefs.getString('user_uuid');

    if (adminId != null) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Userdashboard()));
    }
  }

  Future<void> _addNewUserInfo() async {
    if (_nameController.text.isEmpty) {
      CustomDesign.showCustomToastRed(context, 'Please enter your Name');
      return;
    }

    if (_phoneNoController.text.isEmpty) {
      CustomDesign.showCustomToastRed(context, 'Please enter your Phone no.');
      return;
    }

    if (selectedDepartment == null) {
      CustomDesign.showCustomToastRed(context, 'Please select your department');
      return;
    }

    CustomDesign.showProgressDialog();

    try {
      final uuid = Uuid().v4();

      final user = UserModel(
        uuid: uuid,
        name: _nameController.text.trim(),
        phone: _phoneNoController.text.trim(),
        department: selectedDepartment!,
      );

      // Call API service to add admin
      await UserInfoApiServices().addUser(user);

      // Save UUID in shared preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_uuid', uuid);

      CustomDesign.hideProgressDialog();
      CustomDesign.showCustomToastBlueGrey(context, 'User Information Added Successfully!');
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Userdashboard()));
    } catch (e) {
      CustomDesign.hideProgressDialog();
      CustomDesign.showCustomToastRed(context, "Failed: ${e.toString()}");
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
        child: WillPopScope(
          onWillPop: () async{
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Welcomescreen()));
            return true;
          },
          child: Scaffold(
            backgroundColor: MyColors.background_color,
            body: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  SizedBox(height: 40.h,),

                  ClipOval(
                      child: Image.asset("assets/logo.png",height: 200,width: 200,)),
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 15.w,vertical: 5.h),
                      child: Text("Admin SignIn Form",style: TextStyle(
                          fontSize: 20.sp,fontWeight: FontWeight.bold,color: MyColors.red
                      ),),
                    ),
                  ),
                  Container(
                    height: 1.h,
                    color: MyColors.off_grey_white,
                  ),


                  CustomDesign.textField(
                      controller: _nameController,
                      label: "Name",
                      hint: "Enter Your Name",
                      prefixIcon: Icons.person,
                      keyboardType: TextInputType.text),
                  CustomDesign.textField(
                      controller: _phoneNoController,
                      label: "Phone",
                      hint: "Enter Your Phone No.",
                      prefixIcon: Icons.phone,
                      keyboardType: TextInputType.number),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.w,vertical: 10.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding:  EdgeInsets.only(right: 5),
                              child: Icon(
                                Icons.menu_book,
                                color: MyColors.green,
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                'Department :   ',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                    color: MyColors.text_color),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(
                          width: 150.w,


                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: MyColors.card_border, width: 1),
                              borderRadius:
                              BorderRadius.all(Radius.circular(5.r)),
                              color: MyColors.blue_grey,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.white70,
                                    blurRadius: 6,
                                    offset: Offset(0, 0),
                                    spreadRadius: 6
                                ),
                              ],
                            ),
                            child: DropdownButton<String>(
                              padding: EdgeInsets.symmetric(horizontal: 5.h),
                              underline: SizedBox(),
                              isExpanded: true,
                              value: selectedDepartment,
                              hint: Center(
                                child: Text(
                                  'Department',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                              items: departmentTypes.map((String bloodType) {
                                return DropdownMenuItem<String>(
                                  value: bloodType,
                                  child: Center(
                                    child: Text(
                                      bloodType,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: MyColors.white,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedDepartment = newValue;
                                });
                              },
                              dropdownColor: MyColors.blue_grey,
                              iconEnabledColor: MyColors.text_color_main,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                  SizedBox(height: 20.h,),

                  GestureDetector(
                    onTap: () async {

                      _addNewUserInfo();
                    },
                    child: CustomDesign.button("Submit"),
                  ),


                ],
              ),
            ),
          ),
        ));
  }
}
