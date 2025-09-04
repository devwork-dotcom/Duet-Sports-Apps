import 'package:apps/Custom%20Design/Service.dart';
import 'package:apps/Model%20and%20API/BookingAPIServices.dart';
import 'package:apps/Model%20and%20API/BookingModel.dart';
import 'package:apps/Model%20and%20API/UserInfoAPIServices.dart';
import 'package:apps/Model%20and%20API/UserModel.dart';
import 'package:apps/Views/Login%20Screen/WelcomeScreen.dart';
import 'package:apps/Views/User%20Dashboard/FieldRequest.dart';
import 'package:apps/Views/User%20Dashboard/RequestStatus.dart';
import 'package:apps/Views/User%20Dashboard/UserProfile.dart';
import 'package:apps/myColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

class Userdashboard extends StatefulWidget {
  const Userdashboard({super.key});

  @override
  State<Userdashboard> createState() => _UserdashboardState();
}

class _UserdashboardState extends State<Userdashboard> {

  late Future<List<BookingModel>> _bookingFuture;

  List<BookingModel> _filteredBooked = [];
  List<BookingModel> _allBooking = [];
  TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  UserModel? _userInfoModel;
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

  Future<void> logoutUser(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_uuid');

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Welcomescreen()));

  }

  Future<List<BookingModel>> _fetchallBooking() async {
    List<BookingModel> booking = await BookingApiServices().getAllBookings();

    // Filter only Approved, Pending, Rejected
    List<BookingModel> filtered = booking.where((b) =>
    b.status == 'Approved' || b.status == 'Pending' || b.status == 'Rejected').toList();

    // Assign sort priority: Approved (1), Pending (2), Rejected (3)
    int getPriority(String status) {
      switch (status) {
        case 'Approved':
          return 1;
        case 'Pending':
          return 2;
        case 'Rejected':
          return 3;
        default:
          return 99;
      }
    }

    filtered.sort((a, b) => getPriority(a.status).compareTo(getPriority(b.status)));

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
        onWillPop: () async {
          Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Welcomescreen()));
          return true;
        },
        child: Scaffold(
          backgroundColor: MyColors.grey_white,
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

          drawer: Drawer(
            width: 260.w,
            backgroundColor: MyColors.grey_white,


            child: ListView(
              children: [
                DrawerHeader(
                  padding:EdgeInsets.only(left: 15.w, right: 10.w,top: 6.h,bottom: 6.h) ,

                  decoration: BoxDecoration(color: MyColors.blue_grey),

                  child: Container(

                    child:_userInfoModel == null
                        ? Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(MyColors.white),
                      ),
                    )
                        :  Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 60, // Adjust the width according to the desired image size
                          height: 60, // Adjust the height according to the desired image size
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: MyColors.off_white, // Red border color
                                width: 3.0, // Border width
                              ),
                              boxShadow: [
                                BoxShadow(
                                    color: MyColors.white,
                                    blurRadius: 5,
                                    offset: Offset(0,0),
                                    spreadRadius: 1
                                )
                              ]
                          ),
                          child: ClipOval(
                            child:Image.asset(
                              'assets/logo.png',
                              fit: BoxFit.cover,
                            ),
                          ),

                        ),
                        Text(_userInfoModel!.name,
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15.sp,color: MyColors.white),),
                        Text(_userInfoModel!.phone,
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12.sp,color: MyColors.grey_white),),
                      ],
                    ),

                  ),
                ),

                ListTile(
                  leading: Icon(Icons.person,color: MyColors.off_black,),
                  title: Text('Profile',
                    style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Userprofile()));
                  },

                ),
                ListTile(
                  leading: Icon(Icons.request_quote,color: MyColors.off_black,),
                  title: Text('Request',
                    style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Fieldrequest()));
                  },

                ),
                ListTile(
                  leading: Icon(Icons.check_box,color: MyColors.off_black,),
                  title: Text('Request Status',
                    style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Requeststatus()));
                  },

                ),







                ListTile(leading: Icon(Icons.logout,color: MyColors.off_black,),
                  title: Text('Log out',style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),

                  onTap: (){
                    logoutUser(context);
                    //Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Profilefragment()));
                  },
                ),
              ],
            ),
          ),
          endDrawer: Drawer(
            width: 260.w,
            backgroundColor: MyColors.grey_white,


            child: ListView(
              children: [
                DrawerHeader(
                  padding:EdgeInsets.only(left: 15.w, right: 10.w,top: 6.h,bottom: 6.h) ,

                  decoration: BoxDecoration(color: MyColors.blue_grey),

                  child: Container(

                    child:_userInfoModel == null
                        ? Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(MyColors.white),
                      ),
                    )
                        :  Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 60, // Adjust the width according to the desired image size
                          height: 60, // Adjust the height according to the desired image size
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: MyColors.off_white, // Red border color
                                width: 3.0, // Border width
                              ),
                              boxShadow: [
                                BoxShadow(
                                    color: MyColors.white,
                                    blurRadius: 5,
                                    offset: Offset(0,0),
                                    spreadRadius: 1
                                )
                              ]
                          ),
                          child: ClipOval(
                            child:Image.asset(
                              'assets/logo.png',
                              fit: BoxFit.cover,
                            ),
                          ),

                        ),
                        Text(_userInfoModel!.name,
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15.sp,color: MyColors.white),),
                        Text(_userInfoModel!.phone,
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12.sp,color: MyColors.grey_white),),
                      ],
                    ),

                  ),
                ),

                ListTile(
                  leading: Icon(Icons.person,color: MyColors.off_black,),
                  title: Text('Profile',
                    style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Userprofile()));
                  },

                ),
                ListTile(
                  leading: Icon(Icons.request_quote,color: MyColors.off_black,),
                  title: Text('Request',
                    style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Fieldrequest()));
                  },

                ),
                ListTile(
                  leading: Icon(Icons.check_box,color: MyColors.off_black,),
                  title: Text('Request Status',
                    style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Requeststatus()));
                  },

                ),







                ListTile(leading: Icon(Icons.logout,color: MyColors.off_black,),
                  title: Text('Log out',style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,color: MyColors.off_black),),

                  onTap: (){
                    logoutUser(context);
                    //Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Profilefragment()));
                  },
                ),
              ],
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
