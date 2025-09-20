import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/controllers/contact.dart';
import 'package:tps/controllers/meeting.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/screens/home/meetingDetails.dart';
import 'package:tps/screens/home/meetingJourney.dart';
import 'package:tps/screens/home/startJourney.dart';
import 'package:tps/utils/colors.dart';
// import 'package:dashed_border/dashed_border.dart';

class PreviewDetails extends StatefulWidget {
  const PreviewDetails({super.key});

  static String name = '/preview-details';

  @override
  State<PreviewDetails> createState() => _PreviewDetailsState();
}

class _PreviewDetailsState extends State<PreviewDetails> {
  final controller = Get.find<MeetingController>();
  final contactController = Get.find<ContactController>();

  void showButtonBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColors.whiteColor,
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: 300,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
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
                              Get.offNamed(Meetingjourney.name);
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF01B534),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              // padding: padding,
                            ),
                            child: Text(
                              'Start Driving (15mins)',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 12,
                        ),
                        Container(
                          width: double.infinity,
                          height: 53,
                          child: FilledButton(
                            onPressed: () {
                              Get.offNamed(Meetingjourney.name);
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFBDF0CB),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              // padding: padding,
                            ),
                            child: Text(
                              'Start Walking (35mins)',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff038026),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 12,
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  width: 1.0, color: Color(0xffC1C1C1))),
                          height: 53,
                          child: FilledButton(
                            onPressed: () {
                              // Get.toNamed(Meetingdetails.name);
                              Get.back();
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFffffff),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              // padding: padding,
                            ),
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff535353),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 12,
                        ),
                        Center(
                          child: Text(
                            'Your emergency contacts will be notified immediately \nyou start this journey and safety features activated',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Color(0xff6B6969),
                                fontSize: 12,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // SizedBox(height: 70),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // final inst = controller.getSocial("Instagram") != null;
    // final face = controller.getSocial("Facebook") != null;
    // final twi = controller.getSocial("Twitter") != null;

    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: AppBar(
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              Get.offNamed(Home.name);
            },
            child: Icon(Icons.arrow_back_ios)),
        title: Text(
          'Preview Details',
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Meeting with',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500),
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/edit.svg'),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        'Edit',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.primaryColor,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              children: [
                                Obx(
                                  () => controller.photoImage.value != null
                                      ? CircleAvatar(
                                          radius: 40,
                                          backgroundColor: Color(0xffF4F7F8),
                                          child: Image.file(
                                              controller.photoImage.value!,
                                              // width: 170,
                                              // height: 120,
                                              fit: BoxFit.cover),
                                        )
                                      : CircleAvatar(
                                          radius: 40,
                                          backgroundColor: Color(0xffF4F7F8),
                                          child: SvgPicture.asset(
                                              'assets/icons/camera_new.svg'),
                                        ),
                                ),
                                SizedBox(
                                  width: 14.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${controller.name.text}',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF000000),
                                      ),
                                    ),
                                    Text(
                                      'First time meeting',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF000000),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              height: 24.h,
                            ),
                            Divider(
                              thickness: 2,
                              color: Color(0xffF4F7F8),
                            ),
                            SizedBox(
                              height: 14.h,
                            ),
                            Text(
                              'Verified social profiles',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              height: 18.h,
                            ),
                            Container(
                              width: 85.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(19),
                                  color: Color(0xffFFECE3)),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    controller.getSocial("Instagram") != null
                                        ? SvgPicture.asset(
                                            'assets/icons/instagram.svg')
                                        : controller.getSocial("Facebook") !=
                                                null
                                            ? SvgPicture.asset(
                                                'assets/icons/facebook.svg')
                                            : controller.getSocial("Twitter") !=
                                                    null
                                                ? SvgPicture.asset(
                                                    'assets/icons/twitter-black.svg')
                                                : SizedBox.shrink(),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Text(
                                      'Verified',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xffEF4D4D),
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ),
                            )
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Location & time',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500),
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/edit.svg'),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        'Edit',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.primaryColor,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset('assets/icons/time.svg'),
                                SizedBox(
                                  width: 5.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Duration',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xff777979),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      '${controller.duration.value}',
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              height: 16.h,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                    'assets/icons/location-grey.svg'),
                                SizedBox(
                                  width: 5.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Location',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xff777979),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      '${controller.location.text}',
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                )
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
                                Text(
                                  'Safety Check-in',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500),
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/edit.svg'),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        'Edit',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.primaryColor,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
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
                                    'assets/icons/notification-grey.svg'),
                                SizedBox(
                                  width: 5.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Safety Check-ins',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xff777979),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      'Every ${controller.checkins.value}',
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                )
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
                                Text(
                                  'Monitoring contacts',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500),
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/edit.svg'),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        'Edit',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.primaryColor,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset('assets/icons/monitoring.svg'),
                                SizedBox(
                                  width: 5.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Monitoring contacts',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xff777979),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      '${controller.selectedContact.value}',
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                )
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
                                  'Before you share',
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
                                        'Verify all details are correct',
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
                                        'Confirm emergency contacts are available',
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
                                        'Make sure your phone is fully charged',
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
                                        'Ensure you are meeting with the same person \nas details provideds',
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
                                  'Journey Safety Tips',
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
                                        'Share your live location during the journey',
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
                                        'Stay on main, well-lit routes',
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
                                        'Keep your phone charged and accessible',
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
                                      Container(
                                        width: 250,
                                        child: Text(
                                          'Emergency contacts will be notified when you start',
                                          style: TextStyle(
                                              color: Color(0xff84622D),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400),
                                        ),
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
                        // Get.offNamed(StartJourney.name);
                        showButtonBottomSheet(context);
                        // showModalBottomSheet(context)
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF01B534),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        // padding: padding,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Share and start journey',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          SvgPicture.asset('assets/icons/start.svg'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Center(
                    child: Text(
                      'Your emergency contacts will be notified immediately \nyou start this journey and safety features activated',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Color(0xff6B6969),
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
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
