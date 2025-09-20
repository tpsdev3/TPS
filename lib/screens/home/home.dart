import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tps/controllers/contact.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/home/emergencyContact.dart';
import 'package:tps/screens/home/meetingDetails.dart';
import 'package:tps/screens/home/previewDetails.dart';
import 'package:tps/screens/login/login.dart';
import 'package:tps/utils/colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  static String name = '/home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final contactController = Get.put(ContactController());
  final storage = GetStorage();

  Map<String, dynamic>? user;
  String firstName = '';
  String lastName = '';
  String email = '';
  bool? profileCompleted;

  @override
  void initState() {
    super.initState();
    user = storage.read('user');
    if (user != null) {
      firstName = user!['firstName'] ?? '';
      lastName = user!['lastName'] ?? '';
      email = user!['email'] ?? '';
      profileCompleted = user!['profileCompleted'] ?? false;
    }
  }

  Widget _emptyHome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color(0xffffffff),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    child: SvgPicture.asset('assets/icons/trusted.svg'),
                  ),
                ),
                SizedBox(height: 8.h),
                Center(
                  child: Text(
                    'No Active Meetings',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF000000),
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'Share your location and meeting details \nwith trusted contacts to stay safe',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF7B7B7B),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Center(
                  child: Container(
                    width: 188.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color(0xffA132C6),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('assets/icons/location-white.svg'),
                          SizedBox(width: 5.w),
                          Text(
                            'Plan a new meeting',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFFFFFFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Divider(),
                SizedBox(height: 10.h),
                Text(
                  'Safety Tips',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF000000),
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Color(0xffFFF9E3),
                      borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/tip.svg'),
                            SizedBox(
                              width: 6.w,
                            ),
                            Text(
                              'Always meet in public places and share \nyour plans with trusted contacts',
                              style: TextStyle(
                                  color: Color(0xff84622D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        GestureDetector(
          onTap: () {
            Get.offNamed(Meetingdetails.name);
          },
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Color(0xffA132C6),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/icons/location-white.svg'),
                  SizedBox(height: 10.h),
                  Text(
                    'Share Location',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    textAlign: TextAlign.center,
                    'Meet new people in safety',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFFFFFFF),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color(0xff586BFC),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/icons/help.svg'),
                SizedBox(height: 15.h),
                Text(
                  'Find Help',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  textAlign: TextAlign.center,
                  'Get help from verified people near you',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFFFFFFF),
                  ),
                )
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }

  Widget _mainHome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Meeting Info Box
        GestureDetector(
          onTap: () {
            Get.offNamed(PreviewDetails.name);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(width: 0.5, color: Color(0xffA7AFB4)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Meeting with Uche',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF000000),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xffBDFFEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10.0, vertical: 5),
                          child: Text(
                            'Active',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF065340),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SvgPicture.asset('assets/icons/location-grey.svg'),
                      SizedBox(width: 5.w),
                      Text(
                        'The Hanger Hotel',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF7B7B7B),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SvgPicture.asset('assets/icons/security-icon.svg'),
                      SizedBox(width: 5.w),
                      Text(
                        'Safety features active',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF7B7B7B),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),

        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color(0xff586BFC),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/icons/help.svg'),
                SizedBox(height: 15.h),
                Text(
                  'Find Help',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  textAlign: TextAlign.center,
                  'Get help from verified people near you',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFFFFFFF),
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background2,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xff4D61FC)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.white,
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Text(
                          "${firstName[0].toUpperCase()}${lastName[0].toUpperCase()}",
                          style: TextStyle(color: Color(0xff4A57BD)),
                        ),
                      ),
                      SizedBox(
                        width: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${firstName} ${lastName}',
                            style: TextStyle(
                                color: Color(0xffffffff),
                                fontSize: 15,
                                fontWeight: FontWeight.w500),
                          ),
                          // profileCompleted == true
                          //     ? Text(
                          //         'Premium member',
                          //         style: TextStyle(
                          //             color: Color(0xffffffff),
                          //             fontSize: 12,
                          //             fontWeight: FontWeight.w400),
                          //       )
                          //     : SizedBox.shrink()
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: Color(0xff6A7BFF),
                                    borderRadius: BorderRadius.circular(4)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12.0, horizontal: 20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Your meetings',
                                        style: TextStyle(
                                            color: Color(0xffffffff),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      Text(
                                        '0',
                                        style: TextStyle(
                                            color: Color(0xffffffff),
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // SizedBox(
                              //   width: 10,
                              // ),
                              // Container(
                              //   decoration: BoxDecoration(
                              //       color: Color(0xff6A7BFF),
                              //       borderRadius: BorderRadius.circular(4)),
                              //   child: Padding(
                              //     padding: const EdgeInsets.symmetric(
                              //         vertical: 12.0, horizontal: 20),
                              //     child: Column(
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text(
                              //           'Your meetings',
                              //           style: TextStyle(
                              //               color: Color(0xffffffff),
                              //               fontSize: 12,
                              //               fontWeight: FontWeight.w400),
                              //         ),
                              //         Text(
                              //           '0',
                              //           style: TextStyle(
                              //               color: Color(0xffffffff),
                              //               fontSize: 15,
                              //               fontWeight: FontWeight.w500),
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
            ListTile(
              leading: SvgPicture.asset('assets/icons/trusted.svg'),
              title: Text(
                'Safety Settings',
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Color(0xffB9B9B9),
                size: 18,
              ),
              onTap: () {},
            ),
            SizedBox(
              width: 30,
            ),
            ListTile(
              leading: SvgPicture.asset('assets/icons/contact-blue.svg'),
              title: Text(
                'Emergency Contact',
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Color(0xffB9B9B9),
                size: 18,
              ),
              onTap: () {
                print('${contactController.contacts.value}');
                contactController.contacts.isEmpty
                    ? Get.offNamed(EmptyContact.name)
                    : Get.offNamed(EmergencyContact.name);
              },
            ),
            // SizedBox(
            //   width: 30,
            // ),
            // ListTile(
            //   leading: SvgPicture.asset('assets/icons/location-purple.svg'),
            //   title: Text(
            //     'Share Locations',
            //   ),
            //   trailing: Icon(
            //     Icons.arrow_forward_ios_sharp,
            //     color: Color(0xffB9B9B9),
            //     size: 18,
            //   ),
            //   onTap: () {},
            // ),
            SizedBox(
              width: 30,
            ),
            ListTile(
              leading: SvgPicture.asset(
                'assets/icons/notification.svg',
                width: 20,
              ),
              title: Text(
                'Notifications',
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Color(0xffB9B9B9),
                size: 18,
              ),
              onTap: () {},
            ),
            SizedBox(
              width: 30,
            ),
            Divider(),
            SizedBox(
              width: 30,
            ),
            SizedBox(
              width: 30,
            ),
            ListTile(
              leading: SvgPicture.asset('assets/icons/help-support.svg'),
              title: Text(
                'Help & Support',
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Color(0xffB9B9B9),
                size: 18,
              ),
              onTap: () {},
            ),
            SizedBox(
              width: 30,
            ),
            ListTile(
              leading: SvgPicture.asset('assets/icons/privacy.svg'),
              title: Text(
                'Privacy Policy',
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Color(0xffB9B9B9),
                size: 18,
              ),
              onTap: () {},
            ),

            SizedBox(
              width: 30,
            ),
            ListTile(
              leading: SvgPicture.asset('assets/icons/logout.svg'),
              title: Text(
                'Log out',
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Color(0xffB9B9B9),
                size: 18,
              ),
              onTap: () {
                Get.offAllNamed(Login.name);
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
                child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () =>
                                  _scaffoldKey.currentState?.openDrawer(),
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Icon(Icons.menu, color: Colors.black),
                              ),
                            ),
                            SvgPicture.asset(
                                'assets/icons/notification-icon.svg'),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        _emptyHome(),
                        // _mainHome()
                      ],
                    ),
                  ),
                ],
              ),
            )),

            // SOS Icon at Bottom Center
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: 20.h), // Adds some spacing from bottom
                child: SvgPicture.asset('assets/icons/sos.svg'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
