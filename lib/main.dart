import 'package:apps/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'language/language.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  String? languageCode = prefs.getString('language');

  Locale initialLocale = Locale('bn', 'BD');

  if(languageCode == 'English'){
    initialLocale = Locale('en','US');
  }else if(languageCode == 'Bangla'){
    initialLocale = Locale('bn','BD');
  }
  runApp(MyApp(initialLocale: initialLocale));
}

class MyApp extends StatelessWidget {
  final Locale initialLocale;
  const MyApp({super.key, required this.initialLocale});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_ , child){
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          translations: Languages(),
          locale: initialLocale,
          fallbackLocale: Locale('bn','BD'),

          home: Splashscreen(),

        );
      },


    );
  }
}


