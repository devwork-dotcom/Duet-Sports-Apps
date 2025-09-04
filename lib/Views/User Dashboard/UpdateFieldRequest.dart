import 'package:apps/Custom%20Design/Service.dart';
import 'package:apps/Model%20and%20API/BookingAPIServices.dart';
import 'package:apps/Model%20and%20API/BookingModel.dart';
import 'package:apps/Model%20and%20API/UserInfoAPIServices.dart';
import 'package:apps/Model%20and%20API/UserModel.dart';
import 'package:apps/Views/User%20Dashboard/RequestStatus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../Custom Design/InformationList.dart';
import '../../myColors.dart';

class Updatefieldrequest extends StatefulWidget {
  final BookingModel booking;
  const Updatefieldrequest({super.key, required this.booking});

  @override
  State<Updatefieldrequest> createState() => _UpdatefieldrequestState();
}

class _UpdatefieldrequestState extends State<Updatefieldrequest> {
  bool _isLoading = true;
  UserModel? _userInfoModel;


  String? selectedField;
  String? selectedSport;
  String? selectedPurpose;
  String? selectedBookedType;
  String? selectedStatus;
  String selectedStartDateTimeStr="Select Start Time";
  String selectedEndDateTimeStr="Select End Time";

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchProfileData();
    });

    selectedField = widget.booking.field;
    selectedSport = widget.booking.gameType;
    selectedPurpose = widget.booking.purpose;
    selectedBookedType = widget.booking.bookedBy;
    selectedStartDateTimeStr = widget.booking.startTimeSlot;
    selectedEndDateTimeStr = widget.booking.endTimeSlot;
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


  Future<void> _updaterequest() async {
    // Validate all required fields
    if (selectedField == null || selectedField!.isEmpty) {
      CustomDesign.showCustomToastRed(context, 'Please select a field');
      return;
    }

    if (selectedSport == null || selectedSport!.isEmpty) {
      CustomDesign.showCustomToastRed(context, 'Please select a sport name');
      return;
    }

    if (selectedPurpose == null || selectedPurpose!.isEmpty) {
      CustomDesign.showCustomToastRed(context, 'Please select a purpose');
      return;
    }

    if (selectedBookedType == null || selectedBookedType!.isEmpty) {
      CustomDesign.showCustomToastRed(context, 'Please select a requester identity');
      return;
    }

    if (selectedStartDateTimeStr == null ||
        selectedStartDateTimeStr!.isEmpty ||
        selectedStartDateTimeStr == "Select Start Time") {
      CustomDesign.showCustomToastRed(context, 'Please select your start time');
      return;
    }

    if (selectedEndDateTimeStr == null ||
        selectedEndDateTimeStr!.isEmpty ||
        selectedEndDateTimeStr == "Select End Time") {
      CustomDesign.showCustomToastRed(context, 'Please select your end time');
      return;
    }

    // Validate start time is before end time
    try {
      final startTime = DateTime.parse(selectedStartDateTimeStr);
      final endTime = DateTime.parse(selectedEndDateTimeStr);

      if (endTime.isBefore(startTime)) {
        CustomDesign.showCustomToastRed(context, 'End time must be after start time');
        return;
      }
    } catch (e) {
      CustomDesign.showCustomToastRed(context, 'Invalid time format');
      return;
    }

    final now = DateTime.now();

    // Format the date properly for the API
    final formattedDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    UpdateBookingModel updateModel = UpdateBookingModel(
      rDate: formattedDate,
      field: selectedField!,
      gameType: selectedSport!,
      purpose: selectedPurpose!,
      bookedBy: selectedBookedType!,
      startTimeSlot: selectedStartDateTimeStr,
      endTimeSlot: selectedEndDateTimeStr,
      status: "Pending");

    CustomDesign.showProgressDialog();

    try {

      await BookingApiServices().updateBooking(
          widget.booking.uuid, updateModel);

      CustomDesign.hideProgressDialog();
      CustomDesign.showCustomToastBlueGrey(context, 'Update Request Successfully!');

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Requeststatus()));


    } catch (e) {
      CustomDesign.hideProgressDialog();

      // More user-friendly error messages
      String errorMessage = "Failed to send request";
      if (e.toString().contains("time slot is already booked")) {
        errorMessage = "This time slot is already booked. Please choose another time.";
      } else if (e.toString().contains("Server error")) {
        errorMessage = "Server is temporarily unavailable. Please try again later.";
      } else if (e.toString().contains("400")) {
        errorMessage = "Invalid request data. Please check your inputs.";
      }

      CustomDesign.showCustomToastRed(context, errorMessage);

      // For debugging
      debugPrint("Booking error: ${e.toString()}");
    }
  }


  Future<void> _pickStartDateTime() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (date == null) return;

    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    // Combine date and time into DateTime
    final DateTime combinedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    // Format to desired string: yyyy-MM-dd HH:mm
    final String formatted = DateFormat('yyyy-MM-dd HH:mm').format(combinedDateTime);

    setState(() {
      selectedStartDateTimeStr = formatted;
    });
  }

  Future<void> _pickEndDateTime() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (date == null) return;

    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    // Combine date and time into DateTime
    final DateTime combinedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    // Format to desired string: yyyy-MM-dd HH:mm
    final String formatted = DateFormat('yyyy-MM-dd HH:mm').format(combinedDateTime);

    setState(() {
      selectedEndDateTimeStr = formatted;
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
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Requeststatus()));
            return true;
          },
          child: Scaffold(
            backgroundColor: MyColors.background_color,
            appBar: AppBar(

              automaticallyImplyLeading: false,
              backgroundColor: MyColors.background_color,
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(1.0), // Height of the divider
                child: Container(
                  color: MyColors.off_grey_white, // Divider color
                  height: 1.0, // Thickness of the divider
                ),
              ),

              //centerTitle: true,

              title: _isLoading
                  ? CircularProgressIndicator()
                  : _userInfoModel == null
                  ? const Center(child: Text("No data", style: TextStyle(color: Colors.white)))
                  : Padding(
                padding:  EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_userInfoModel!.name, style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                                color: MyColors.blue_grey

                            ),),
                            Text(_userInfoModel!.phone, style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                                color: MyColors.blue_grey

                            ),),



                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),

            body: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [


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
                                Icons.check_box,
                                color: MyColors.green,
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                'Field Name :   ',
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
                              value: selectedField,
                              hint: Center(
                                child: Text(
                                  'Field',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                              items: duetFieldTypes.map((String bloodType) {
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
                                  selectedField = newValue;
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
                                Icons.check_box,
                                color: MyColors.green,
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                'Sports Type :   ',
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
                              value: selectedSport,
                              hint: Center(
                                child: Text(
                                  'Sports',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                              items: gameNames.map((String bloodType) {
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
                                  selectedSport = newValue;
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
                                Icons.check_box,
                                color: MyColors.green,
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                'Purpose :   ',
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
                              value: selectedPurpose,
                              hint: Center(
                                child: Text(
                                  'Purpose',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                              items: purposeTypes.map((String bloodType) {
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
                                  selectedPurpose = newValue;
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
                                Icons.check_box,
                                color: MyColors.green,
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                'Booking By :   ',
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
                              value: selectedBookedType,
                              hint: Center(
                                child: Text(
                                  'Select',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                              items: bookingTypes.map((String bloodType) {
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
                                  selectedBookedType = newValue;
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

                  GestureDetector(
                    onTap: () {
                      _pickStartDateTime();
                    },
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: MyColors.off_white, width: 1.w),
                            borderRadius: BorderRadius.circular(10.r),
                            color: MyColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: MyColors.grey_white.withOpacity(0.9),
                                blurRadius: 10,
                                offset: Offset(0, 3),
                              )
                            ]),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical:  12.w,horizontal: 15.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                selectedStartDateTimeStr,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.text_color_main,
                                    fontWeight: FontWeight.normal),
                              ),
                              Icon(
                                Icons.calendar_month,
                                color: MyColors.green,
                                size: 24.h,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      _pickEndDateTime();
                    },
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: MyColors.off_white, width: 1.w),
                            borderRadius: BorderRadius.circular(10.r),
                            color: MyColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: MyColors.grey_white.withOpacity(0.9),
                                blurRadius: 10,
                                offset: Offset(0, 3),
                              )
                            ]),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical:  12.w,horizontal: 15.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                selectedEndDateTimeStr,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.text_color_main,
                                    fontWeight: FontWeight.normal),
                              ),
                              Icon(
                                Icons.calendar_month,
                                color: MyColors.green,
                                size: 24.h,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h,),
                  GestureDetector(
                      onTap: (){

                        _updaterequest();
                      },

                      child: CustomDesign.button("Update Request"))

                ],
              ),
            ),
          ),
        ));
  }
}
