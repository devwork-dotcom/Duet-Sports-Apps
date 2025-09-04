import 'dart:developer';
import 'package:apps/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../myColors.dart';


class Languageselection extends StatefulWidget {
  const Languageselection({super.key});

  @override
  State<Languageselection> createState() => _LanguageselectionState();
}

class _LanguageselectionState extends State<Languageselection> {

  String? selectedLanguage;

  // List of language names with their corresponding emoji flags
  //https://flagpedia.net/emoji#google_vignette
  final List<Map<String, String>> languages = [
    {"name": "Bangla", "flag": "🇧🇩"},  // Bangladeshi Flag
    {"name": "English", "flag": "🇺🇸"},  // US Flag
  ];

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  // Load the saved language from SharedPreferences
  _loadLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedLanguage = prefs.getString('language') ?? null;
    });

    // Update locale based on the saved language
    if (selectedLanguage == "Bangla") {
      Get.updateLocale(Locale('bn', 'BD'));
    } else if (selectedLanguage == "English") {
      Get.updateLocale(Locale('en', 'US'));
    }
  }

  // Save the selected language to SharedPreferences and update locale
  _saveLanguage(String language) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);

    // Update locale based on selected language
    if (language == "Bangla") {
      Get.updateLocale(Locale('bn', 'BD'));
    } else if (language == "English") {
      Get.updateLocale(Locale('en', 'US'));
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
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              SizedBox(height: 90.h),
              Container(
                height: 150.h,
                width: 150.h,
                child: Image.asset('assets/logo.png'),
              ),

              SizedBox(height: 20.h),

              Text(
                'select_language'.tr,
                style: TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                  color:MyColors.green,
                ),
              ),


              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                color:MyColors.off_green,
                height: 1.h,
              ),

              SizedBox(height: 20.h),

              // Dropdown for selecting language with flag emoji and name
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 60.w,),
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color:MyColors.green,),
                      borderRadius: BorderRadius.all(Radius.circular(5.r)),
                      color:MyColors.green,

                      boxShadow: [
                        BoxShadow(
                            color:MyColors.white.withOpacity(0.9),
                            blurRadius: 4,
                            offset: Offset(0, 1)
                        )
                      ]
                  ),
                  child: DropdownButton<String>(
                    padding: EdgeInsets.all( 5.h),
                    underline: SizedBox(),
                    isExpanded: true,
                    value: selectedLanguage,
                    hint: Text(
                      'Select Language',
                      style: TextStyle(
                        fontSize: 20.sp,
                        color:MyColors.white,
                      ),
                    ),
                    items: languages.map((Map<String, String> language) {
                      return DropdownMenuItem<String>(
                        value: language["name"],
                        child: Row(
                          children: [
                            Text(
                              language["flag"]!,  // Flag emoji
                              style: TextStyle(
                                fontSize: 20.sp,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              language["name"]!,
                              style: TextStyle(
                                fontSize: 20.sp,
                                color:MyColors.white,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedLanguage = newValue;
                      });
                      if (newValue != null) {
                        _saveLanguage(newValue);// Save selected language


                      }
                    },
                    dropdownColor: MyColors.green,
                    iconEnabledColor: MyColors.white,
                  ),
                ),
              ),

              SizedBox(height: 60.h),

              // Next Button
              GestureDetector(
                onTap: (){
                  if (selectedLanguage != null) {
                    Navigator.push(context,MaterialPageRoute(
                      builder: (context) => Splashscreen(),
                    ),
                    );
                  } else {

                    //CustomDesign.snackbar('Please select a language');

                  }
                },
                  //child: CustomDesign.button('Next')
                  child: Text('data')
              ),

              SizedBox(height: 20.h),
              




            ],
          ),
        ),
      ),
    );
  }
}
