import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/screens/home/cancelJourney.dart';
import 'package:tps/screens/home/startJourney.dart';
import 'package:tps/utils/colors.dart';
// import 'package:dashed_border/dashed_border.dart';

class Meetingjourney extends StatefulWidget {
  const Meetingjourney({super.key});

  static String name = '/meeting-journey';

  @override
  State<Meetingjourney> createState() => _MeetingjourneyState();
}

class _MeetingjourneyState extends State<Meetingjourney> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: AppBar(
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              Get.offNamed(StartJourney.name);
            },
            child: Icon(Icons.arrow_back_ios)),
        title: Text(
          'Journey to meeting',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Color(0xffffffff),
      ),
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SvgPicture.asset('assets/icons/map.svg'),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Color(0xffEEF4FF),
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Distance Remaining',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.w400),
                                ),
                                Text(
                                  '0.5 miles',
                                  style: TextStyle(
                                      fontSize: 21,
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            SvgPicture.asset('assets/icons/start-colored.svg'),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Color(0xffffffff),
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Meeting with Uche',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Color(0xffEAFFF0),
                                        borderRadius:
                                            BorderRadius.circular(30)),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        'En Route',
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: Color(0xff097126),
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                      'assets/icons/location-black.svg'),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    'The Hanger Hotel',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                      'assets/icons/time-black.svg'),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    'ETA: 10 minutes',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Row(
                                children: [
                                  SvgPicture.asset('assets/icons/security.svg'),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    'Location tracking active',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                            ]),
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      'Your emergency contacts have been notified and \nmonitoring is active',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Color(0xffffffff),
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notification Status',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Bestie',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400),
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset('assets/icons/viewed.svg'),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Text(
                                      'Viewed',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xff097126),
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Mary',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400),
                                ),
                                Text(
                                  'Sent',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xff777A7C),
                                      fontWeight: FontWeight.w400),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Color(0xffFFF9E3),
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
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
                                  'Stay Alert',
                                  style: TextStyle(
                                      color: Color(0xff84622D),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 35.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        width: 6, // Bullet size
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: Color(0xff84622D),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Keep to well-lit and populated areas',
                                        style: TextStyle(
                                            color: Color(0xff84622D),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        width: 6, // Bullet size
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: Color(0xff84622D),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Share live location with emergency contacts',
                                        style: TextStyle(
                                            color: Color(0xff84622D),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        width: 6, // Bullet size
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: Color(0xff84622D),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Emergency features are readily available',
                                        style: TextStyle(
                                            color: Color(0xff84622D),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(8)),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 53,
                    child: FilledButton(
                      onPressed: () {
                        Get.offNamed(CancelJourney.name);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFF8D3DA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        // padding: padding,
                      ),
                      child: Text(
                        'Cancel Journey',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffBE0627),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      )),
    );
  }
}
