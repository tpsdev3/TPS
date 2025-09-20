import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/screens/home/endJourney.dart';
import 'package:tps/screens/home/meetingJourney.dart';
// import 'package:dashed_border/dashed_border.dart';

class CancelJourney extends StatefulWidget {
  const CancelJourney({super.key});

  static String name = '/cancel-journey';

  @override
  State<CancelJourney> createState() => _CancelJourneyState();
}

class _CancelJourneyState extends State<CancelJourney> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: AppBar(
        centerTitle: false,
        leading: Transform.scale(
          scale: 0.6,
          child: SvgPicture.asset(
            'assets/icons/warning-2.svg',
            width: 20,
            height: 20,
          ),
        ),
        title: Text(
          'Cancel Journey',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        actions: [
          InkWell(
              onTap: () {
                Get.offNamed(Meetingjourney.name);
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Icon(Icons.close),
              ))
        ],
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
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Color(0xffF8D3DA),
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Text(
                          'Are you sure you want to cancel your active journey? \nThis will end all safety monitoring for this meeting.',
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xffBE0627),
                              fontWeight: FontWeight.w500),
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
                              Text(
                                'Current Journey',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.w500),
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
                                    'Safety monitoring will be dectivated',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xff565656),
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
                                      'assets/icons/notification-icon.svg'),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    'Safety Check-ins will be stopped ',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xff565656),
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Row(
                                children: [
                                  Image.asset('assets/icons/contact-black.png'),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    'Guardian monitoring will end',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xff565656),
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                            ]),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Color(0xffEEF4FF),
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/notification-2.svg',
                              width: 20,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Guardian notice',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xff2E3DB7),
                                      fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  'Your emergency contact will be notifies that you’ve \ncancelled the journey',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xff2E3DB7),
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
                                  'Need help',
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'If you\'re feeling unsafe, use \nemergency options instead of \ncanceling',
                                            style: TextStyle(
                                                color: Color(0xff84622D),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          SizedBox(height: 5),
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Color(0xffF91941),
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Text(
                                                'Emergency SOS',
                                                style: TextStyle(
                                                    color: Color(0xffffffff),
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                            ),
                                          )
                                        ],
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 175.w,
                        height: 53,
                        child: FilledButton(
                          onPressed: () {
                            Get.offNamed(EndJourney.name);
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFEBEBEB),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            // padding: padding,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.arrow_back,
                                color: Colors.black,
                              ),
                              Text(
                                'Continue Journey',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff000000),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 160.w,
                        height: 53,
                        child: FilledButton(
                          onPressed: () {
                            Get.offNamed(Meetingjourney.name);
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
