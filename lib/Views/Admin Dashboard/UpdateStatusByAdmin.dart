import 'package:apps/Custom%20Design/InformationList.dart';
import 'package:apps/Custom%20Design/Service.dart';
import 'package:apps/Model%20and%20API/AdminInfoAPIServices.dart';
import 'package:apps/Model%20and%20API/AdminModel.dart';
import 'package:apps/Model%20and%20API/BookingAPIServices.dart';
import 'package:apps/Model%20and%20API/BookingModel.dart';
import 'package:apps/Views/Admin%20Dashboard/AdminDashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../myColors.dart';

class Updatestatusbyadmin extends StatefulWidget {
  final BookingModel booking;
  const Updatestatusbyadmin({super.key, required this.booking});

  @override
  State<Updatestatusbyadmin> createState() => _UpdatestatusbyadminState();
}

class _UpdatestatusbyadminState extends State<Updatestatusbyadmin> {
  bool _isLoading = true;
  AdminModel? _adminInfoModel;



  String? selectedStatus;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchProfileData();
    });

    selectedStatus = widget.booking.status;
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


  Future<void> _updaterequest() async {


    String formattedDateTime = DateFormat('yyyy-MM-dd hh:mm a').format(DateTime.now());
    UpdateBookingModel updateModel = UpdateBookingModel(
        status: selectedStatus,
        aDate: formattedDateTime,
        aName: _adminInfoModel!.name,
        aPhone: _adminInfoModel!.phone,
        aUuid: _adminInfoModel!.uuid,
        aDesignation: _adminInfoModel!.department,
    );

    CustomDesign.showProgressDialog();

    try {

      await BookingApiServices().updateBooking(
          widget.booking.uuid, updateModel);

      CustomDesign.hideProgressDialog();
      CustomDesign.showCustomToastBlueGrey(context, 'Update Request Successfully!');

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Admindashboard()));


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
                  : _adminInfoModel == null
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
                            Text(_adminInfoModel!.name, style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                                color: MyColors.blue_grey

                            ),),
                            Text(_adminInfoModel!.phone, style: TextStyle(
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
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(

                      children: [
                        Expanded(
                          flex: 1,
                          child: Text("Feld Name ", style: TextStyle(
                            color: MyColors.text_color_main,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp
                          ),),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(" :  ${widget.booking.field} ", style: TextStyle(
                            color: MyColors.text_color_sub,
                            fontWeight: FontWeight.normal,
                            fontSize: 14.sp
                          ),),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(

                      children: [
                        Expanded(
                          flex: 1,
                          child: Text("Sports type ", style: TextStyle(
                            color: MyColors.text_color_main,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp
                          ),),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(" :  ${widget.booking.gameType} ", style: TextStyle(
                            color: MyColors.text_color_sub,
                            fontWeight: FontWeight.normal,
                            fontSize: 14.sp
                          ),),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(

                      children: [
                        Expanded(
                          flex: 1,
                          child: Text("Purpose ", style: TextStyle(
                              color: MyColors.text_color_main,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp
                          ),),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(" :  ${widget.booking.purpose} ", style: TextStyle(
                              color: MyColors.text_color_sub,
                              fontWeight: FontWeight.normal,
                              fontSize: 14.sp
                          ),),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(

                      children: [
                        Expanded(
                          flex: 1,
                          child: Text("Booked By ", style: TextStyle(
                              color: MyColors.text_color_main,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp
                          ),),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(" :  ${widget.booking.bookedBy} ", style: TextStyle(
                              color: MyColors.text_color_sub,
                              fontWeight: FontWeight.normal,
                              fontSize: 14.sp
                          ),),
                        ),
                      ],
                    ),
                  ),


                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(

                      children: [
                        Expanded(
                          flex: 1,
                          child: Text("Start Time ", style: TextStyle(
                              color: MyColors.text_color_main,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp
                          ),),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(" :  ${widget.booking.startTimeSlot} ", style: TextStyle(
                              color: MyColors.text_color_sub,
                              fontWeight: FontWeight.normal,
                              fontSize: 14.sp
                          ),),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(

                      children: [
                        Expanded(
                          flex: 1,
                          child: Text("End Time ", style: TextStyle(
                              color: MyColors.text_color_main,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp
                          ),),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(" :  ${widget.booking.endTimeSlot} ", style: TextStyle(
                              color: MyColors.text_color_sub,
                              fontWeight: FontWeight.normal,
                              fontSize: 14.sp
                          ),),
                        ),
                      ],
                    ),
                  ),


                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      color: MyColors.off_grey_white,
                      height: 1,
                    ),
                  ),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Requester Info : ",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: MyColors.text_color_sub,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,

                      ),
                      Text(
                        "Name : "+widget.booking.uName,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                          color: MyColors.text_color_sub,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,

                      ),
                      Text(
                        "Phone : "+ widget.booking.uPhone,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                          color: MyColors.text_color_sub,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,

                      ),
                      Text(
                        "Department : "+ widget.booking.department,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                          color: MyColors.text_color_sub,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,

                      ),
                      Text(
                        "Time : "+ widget.booking.rDate,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                          color: MyColors.text_color_sub,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,

                      ),
                    ],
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
                                'Status :   ',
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
                              value: selectedStatus,
                              hint: Center(
                                child: Text(
                                  'Select',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                              items: statusTypes.map((String bloodType) {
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
                                  selectedStatus = newValue;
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
