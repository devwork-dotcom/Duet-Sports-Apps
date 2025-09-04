
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../myColors.dart';

class CustomDesign {

/*  static void snackbar(String message, {String title = "DUET"})
  {
    Get.snackbar(
      title, // Empty title to hide default text
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green, // Make background transparent
      duration: const Duration(seconds: 3),
      borderRadius: 10,
      titleText: Text(title,style: TextStyle(color: MyColors.white,fontSize: 20.sp),),
      messageText: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: [
            BoxShadow(
                color: Colors.white70,
                blurRadius: 4,
                offset: Offset(0, 0),
                spreadRadius: 2
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.info, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: Colors.white, fontSize: 16.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void snackbarRed(String message, {String title = "DUET"})
  {
    Get.snackbar(
      title, // Empty title to hide default text
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.redAccent, // Make background transparent
      duration: const Duration(seconds: 3),
      borderRadius: 10,
      titleText: Text(title,style: TextStyle(color: MyColors.white,fontSize: 20.sp),),
      messageText: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: [
            BoxShadow(
                color: Colors.white70,
                blurRadius: 4,
                offset: Offset(0, 0),
                spreadRadius: 2
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.info, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: Colors.white, fontSize: 16.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }*/

  static void showProgressDialog() {
    Get.dialog(
      UnconstrainedBox(
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white, // Dialog background color
              borderRadius: BorderRadius.circular(8),
            ),
            child: const SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                backgroundColor: Colors.red, // Replace with your custom color if needed
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }



  static void hideProgressDialog() {
    if (Get.isDialogOpen!) {
      Get.back(); // Close the dialog
    }
  }

  static Widget button(String text) {
    return Container(
      decoration: BoxDecoration(
        color: MyColors.green, // Background color
        borderRadius: BorderRadius.circular(8.r), // Rounded corners

        boxShadow: [
          BoxShadow(
            color: Colors.white,
            blurRadius: 7,
            offset: Offset(0, 0),
            spreadRadius: 5,
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 50.w),
      child: IntrinsicWidth( // Ensures width adjusts to text size
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: MyColors.white,
              fontSize: 16.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  static Widget elevated_button(String text) {
    return Container(
      width: 250.w,
      decoration: BoxDecoration(
        color: MyColors.off_grey_white, // Background color
        borderRadius: BorderRadius.circular(40.r), // Rounded corners

        boxShadow: [
          BoxShadow(
            color: Colors.white,
            blurRadius: 7,
            offset: Offset(0, 0),
            spreadRadius: 5,
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(vertical: 7.h, ),
      child: IntrinsicWidth( // Ensures width adjusts to text size
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: MyColors.text_color_main,
              fontSize: 16.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  static Widget textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData prefixIcon, // Now required
    required TextInputType keyboardType,
  })
  {return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: MyColors.text_color_main, // Label color
          ),
          hintText: hint,
          hintStyle: TextStyle(
            color: MyColors.green,
          ),
          prefixIcon: Icon(prefixIcon, color: MyColors.green), // Required Prefix Icon
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: MyColors.grey_white, // Border color when not focused
              width: 1.0.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: MyColors.green, // Border color when focused
              width: 1.0.w,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.0.w,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.0.w,
            ),
          ),
          fillColor: MyColors.white,
          filled: true,
          errorStyle: TextStyle(
            fontSize: 14.sp,
            color: Colors.red,
            height: 0.5.h, // Adjust this value for spacing
          ),
        ),
        style: TextStyle(
          fontSize: 14.sp,
          color: MyColors.text_color_main, // Text color
        ),
        keyboardType: keyboardType,
        cursorColor: MyColors.text_color_main, // Cursor color
        maxLines: null, // Allows infinite lines if needed
        minLines: 1, // Starts with 1 line and grows as needed
        expands: false, // Disable filling entire height; grows as text increases
      ),
    );}


  static Widget customContainerShadow({required Widget child})
  {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: MyColors.background_color,
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: [
            BoxShadow(
                color: MyColors.blue_grey,
                blurRadius: 1,
                offset: Offset(0, 0),
            )
          ]
      ),
      child: child,
    );
  }


  static Widget buildShimmerAppBar() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        children: [
          CircleAvatar(radius: 20, backgroundColor: Colors.white),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 100, height: 14, color: Colors.white),
              SizedBox(height: 6),
              Container(width: 150, height: 12, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  static Widget buildShimmerBody() {
    return ListView.builder(
      itemCount: 6,
      padding: EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Container(height: 80),
          ),
        );
      },
    );
  }


  static void showCustomToastBlueGrey(BuildContext context, String message) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (_) => Positioned(
        bottom: 100,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: MyColors.blue_grey,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(child: Image.asset("assets/logo.png",height: 20.h,width: 20.h,)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(Duration(seconds: 3), () => entry.remove());
  }
  static void showCustomToastRed(BuildContext context, String message) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (_) => Positioned(
        bottom: 100,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: MyColors.red,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(child: Image.asset("assets/logo.png",height: 20.h,width: 20.h,)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(Duration(seconds: 3), () => entry.remove());
  }






  }



