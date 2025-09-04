import 'package:apps/Model%20and%20API/AdminModel.dart';
import 'package:apps/Model%20and%20API/BookingAPIServices.dart';
import 'package:apps/Model%20and%20API/BookingModel.dart';
import 'package:apps/Views/Admin%20Dashboard/AdminDashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Custom Design/Service.dart';
import '../../Model and API/AdminInfoAPIServices.dart';
import '../../myColors.dart';

class Adminapprovedstatus extends StatefulWidget {
  const Adminapprovedstatus({super.key});

  @override
  State<Adminapprovedstatus> createState() => _AdminapprovedstatusState();
}

class _AdminapprovedstatusState extends State<Adminapprovedstatus> {

  late Future<List<BookingModel>> _bookingFuture;

  List<BookingModel> _filteredBooked = [];
  List<BookingModel> _allBooking = [];
  TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  AdminModel? _adminIfoModel;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchProfileData();
    });

    _bookingFuture = _fetchallBooking();
    _searchController.addListener(() {
      _filterStudentInformation(_searchController.text);
    });
  }

  Future<void> _fetchProfileData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? userId = preferences.getString('admin_uuid');

    if (userId != null) {
      _adminIfoModel = await AdminInfoApiServices().getAdminByUUID(userId);
    } else {
      throw Exception("No user ID found in SharedPreferences");
    }

    setState(() {
      _isLoading = false;
    });
  }



  Future<List<BookingModel>> _fetchallBooking() async {
    List<BookingModel> booking = await BookingApiServices().getAllBookings();

    // Filter only Pending and Rejected
    List<BookingModel> filtered = booking.where((b) =>
    b.status == 'Approved').toList();



    setState(() {
      _allBooking = filtered;
      _filteredBooked = filtered;
    });

    return filtered;
  }



  void _filterStudentInformation(String query) {

    setState(() {
      if (query.isEmpty) {
        _filteredBooked = _allBooking;
      } else {

        List<String> keywords = query.toLowerCase().split(' ');
        _filteredBooked = _allBooking.where((booking) {
          // Combine searchable fields into one string
          String searchableText = booking.uName + ' ' + booking.uPhone+' ' + booking.department+' ' + booking.rDate
              +' ' + booking.field +' ' + booking.gameType
              +' ' + booking.purpose+' ' + booking.bookedBy+' ' + booking.startTimeSlot+' ' + booking.endTimeSlot
              +' ' + booking.status+' ' + booking.aName+' ' + booking.aPhone+' ' + booking.aDesignation
              +' ' + booking.aDate
              .toLowerCase();

          // Check if all keywords are present in searchable text
          return keywords.every((word) => searchableText.contains(word));
        }).toList();
      }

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
                : _adminIfoModel == null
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
                          Text(_adminIfoModel!.name, style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                              color: MyColors.blue_grey

                          ),),
                          Text(_adminIfoModel!.phone, style: TextStyle(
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

          body: Column(
            children: [

              // Search Bar
              Padding(
                padding: EdgeInsets.all(10.0.w),
                child: SizedBox(

                  child: TextField(
                    controller: _searchController,

                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(color: MyColors.off_white),
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 15.w, right: 8.w), // Adjust spacing
                        child: Icon(Icons.search, color: MyColors.hint_color, size: 22.sp),
                      ),
                      prefixIconConstraints: BoxConstraints(
                        minWidth: 40.w, // Ensures prefix icon does not take extra space
                        minHeight: 40.h,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 10.h), // Adjust vertical alignment
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.w),
                        borderSide: BorderSide(color: MyColors.card_border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                        borderSide: BorderSide(
                          color: MyColors.card_border,
                          width: 1.0.w,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                        borderSide: BorderSide(
                          color: MyColors.card_border,
                          width: 1.0.w,
                        ),
                      ),
                      fillColor: MyColors.white,
                      filled: true,
                    ),
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: MyColors.deep_blue,
                    ),
                    keyboardType: TextInputType.text,
                    cursorColor: MyColors.deep_blue,
                  ),
                ),
              ),

              Expanded(
                child: FutureBuilder<List<BookingModel>>(
                  future: _bookingFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      // Shimmer effect while loading
                      return CustomDesign.buildShimmerBody();
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text("No data found."));
                    }

                    List<BookingModel> booking = snapshot.data!;

                    return ListView.builder(
                      itemCount: _filteredBooked.length,
                      itemBuilder: (context, index) {
                        BookingModel booking = _filteredBooked[index];
                        return Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 5.h),
                          child: CustomDesign.customContainerShadow(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.h),
                              child: Column(

                                children: [


                                  // Student Info
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [

                                      Text(
                                        booking.status,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: booking.status == 'Pending'
                                              ? Colors.black
                                              : booking.status == 'Approved'
                                              ? Colors.green
                                              : booking.status == 'Rejected'
                                              ? Colors.red
                                              : MyColors.text_color_sub, // fallback color
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                      ),

                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text("Field Name : ",
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.black,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Text(booking.field,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.text_color_sub,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text("Sport Type : ",
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.black,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Text(booking.gameType,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.text_color_sub,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text("Purpose : ",
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.black,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Text(booking.purpose,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.text_color_sub,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text("Booked By : ",
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.black,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Text(booking.bookedBy,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.text_color_sub,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text("Start Time : ",
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.black,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Text(booking.startTimeSlot,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.text_color_sub,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text("End Time : ",
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.black,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Text(booking.endTimeSlot,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          color: MyColors.text_color_sub,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                    ],
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      color: MyColors.off_grey_white,
                                      height: 1,
                                    ),
                                  ),

                                  Row(

                                    children: [
                                      Expanded(
                                          flex: 1,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Requester : ",
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Name : "+booking.uName,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Phone : "+ booking.uPhone,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Department : "+ booking.department,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Time : "+ booking.rDate,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                            ],
                                          )),
                                      Expanded(
                                          flex: 1,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Admin : ",
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Name : "+booking.aName,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Phone : "+ booking.aPhone,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Department : "+ booking.aDesignation,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                              Text(
                                                "Time : "+ booking.aDate,
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                  color: MyColors.text_color_sub,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                            ],
                                          )),

                                    ],
                                  ),









                                  SizedBox(height: 4.h),

















                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

