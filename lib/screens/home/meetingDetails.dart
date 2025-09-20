import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tps/controllers/contact.dart';
import 'package:tps/controllers/meeting.dart';
import 'package:tps/screens/home/emergencyContact.dart';
import 'package:tps/screens/home/facebook.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/screens/home/instagram.dart';
import 'package:tps/screens/home/previewDetails.dart';
import 'package:tps/screens/home/twitter.dart';
import 'package:tps/utils/colors.dart';
// import 'package:dashed_border/dashed_border.dart';

class Meetingdetails extends StatefulWidget {
  const Meetingdetails({super.key});

  static String name = '/meeting-details';

  @override
  State<Meetingdetails> createState() => _MeetingdetailsState();
}

class _MeetingdetailsState extends State<Meetingdetails> {
  final controller = Get.put(MeetingController());
  final contactController = Get.put(ContactController());

  String? selectedDuration;
  String? selectedCheckIn;
  String? selectedShare;
  String? errorMessage;

  void _selectDuration(String duration) {
    setState(() {
      selectedDuration = duration;
      controller.duration.value = duration;
      errorMessage = null;
    });

    print('selected duration: $selectedDuration');
  }

  void _selectCheckIn(String checkIn) {
    setState(() {
      selectedCheckIn = checkIn;
      controller.checkins.value = checkIn;
      // errorMessage = null;
    });

    print('selected checkin: $selectedCheckIn');
  }

  void _selectShare(String name, number) {
    setState(() {
      selectedShare = name;
      controller.selectedContact.value = name;
      // errorMessage = null;
    });

    print('selected share: $selectedShare');
  }

  // File? photoImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Gallery'),
                onTap: () async {
                  final picked =
                      await _picker.pickImage(source: ImageSource.gallery);
                  if (picked != null) {
                    // setImage(File(picked.path));
                    controller.setPhoto(File(picked.path));
                  }
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Camera'),
                onTap: () async {
                  final picked =
                      await _picker.pickImage(source: ImageSource.camera);
                  if (picked != null) {
                    // setImage(File(picked.path));
                    controller.setPhoto(File(picked.path));
                  }
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void setImage(File file) {
    setState(() {
      // photoImage = file;
      controller.photoImage.value = file;
      // if (type == 'front') {
      //   frontImage = file;
      // } else if (type == 'back') {
      //   backImage = file;
      // } else if (type == 'facial') {
      //   facialImage = file;
      // }
    });
  }

  // void _continue() {
  //   if (selectedDuration == null) {
  //     setState(() {
  //       errorMessage = 'Please select your age';
  //     });
  //   }
  // }

  Widget _buildDuration(String duration) {
    bool isSelected = selectedDuration == duration;
    return GestureDetector(
      onTap: () => _selectDuration(duration),
      child: Container(
        width: 110.w,
        height: 38.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? AppColors.primaryColor : Color(0xffF4F7F8),
        ),
        child: Center(
          child: Text(
            duration,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckIn(String checkIn) {
    bool isSelected = selectedCheckIn == checkIn;
    return GestureDetector(
      onTap: () => _selectCheckIn(checkIn),
      child: Container(
        width: 110.w,
        height: 38.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? AppColors.primaryColor : Color(0xffF4F7F8),
        ),
        child: Center(
          child: Text(
            checkIn,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShare(String name, number) {
    bool isSelected = selectedShare == name;
    return GestureDetector(
      onTap: () => _selectShare(name, number),
      child: Container(
        width: 344.w,
        height: 71.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color(0xffEEF4FF),
            border: Border.all(
              width: isSelected ? 0.5 : 0,
              color: isSelected ? Color(0xffA9CFFC) : Colors.transparent,
            )),
        child: IntrinsicHeight(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                isSelected
                    ? SvgPicture.asset('assets/icons/contact-blue.svg')
                    : SvgPicture.asset('assets/icons/contact-grey.svg'),
                SizedBox(
                  width: 10.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Color(0xff4D61FC) : Colors.black,
                      ),
                    ),
                    Text(
                      number,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff6E6E6E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
          'Share Meeting Details',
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
                            Text(
                              'Who are you meeting?',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Text(
                              'Name',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            TextField(
                              controller: controller.name,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                hintText: "Enter their name",
                                hintStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400),
                                border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Colors.blue, width: 0.5),
                                    borderRadius: BorderRadius.circular(10)),
                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color(0xffA7AFB4), width: 0.5),
                                    borderRadius: BorderRadius.circular(10)),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Colors.green, width: 0.5),
                                    borderRadius: BorderRadius.circular(10)),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 14),
                              ),
                            ),
                            SizedBox(
                              height: 24.h,
                            ),
                            Text(
                              'Photo (Optional)',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            GestureDetector(
                              onTap: () => pickImage(),
                              child: DottedBorder(
                                // strokeCap: ,
                                color: Color(0xffD6D6D6),
                                strokeWidth: 1,
                                child: Container(
                                  width: double.infinity,
                                  height: 100.h,
                                  child: Center(
                                    child: Obx(() =>
                                        controller.photoImage.value != null
                                            ? Image.file(
                                                controller.photoImage.value!,
                                                width: 170,
                                                height: 120,
                                                fit: BoxFit.cover)
                                            : Text('Add photo',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w400))),

                                    // controller.photoImage.value != null
                                    //     ? Image.file(
                                    //         controller.photoImage.value!,
                                    //         width: 170,
                                    //         height: 120,
                                    //         fit: BoxFit.cover)
                                    //     : Text(
                                    //         'Add photo',
                                    //         style: TextStyle(
                                    //             fontSize: 12,
                                    //             fontWeight: FontWeight.w400),
                                    //       ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 32.h,
                            ),
                            Text(
                              'Social media (Optional)',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            Row(
                              children: [
                                // GestureDetector(
                                //   onTap: () {
                                //     Get.toNamed(Instagram.name);
                                //     // Get.offNamed(Instagram.name);
                                //   },
                                //   child: Container(
                                //     decoration: BoxDecoration(
                                //         borderRadius: BorderRadius.circular(8),
                                //         border: Border.all(
                                //             width: 1.0,
                                //             color: Color(0xffDEDEDE))),
                                //     child: Padding(
                                //       padding: const EdgeInsets.all(10.0),
                                //       child: Row(
                                //         children: [
                                //           SvgPicture.asset(
                                //               'assets/icons/instagram.svg'),
                                //           SizedBox(
                                //             width: 14.h,
                                //           ),
                                //           Text(
                                //             'Add',
                                //             style: TextStyle(
                                //                 fontSize: 12,
                                //                 fontWeight: FontWeight.w400,
                                //                 color: Colors.black),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //   ),
                                // ),

                                Obx(() {
                                  final added =
                                      controller.getSocial("Instagram") != null;
                                  return GestureDetector(
                                    onTap: () {
                                      Get.toNamed(Instagram.name);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            width: 1.0,
                                            color: Color(0xffDEDEDE)),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                                'assets/icons/instagram.svg'),
                                            SizedBox(width: 14.h),
                                            Text(
                                              added ? 'Added' : 'Add',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: added
                                                      ? Colors.green
                                                      : Colors.black),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }),

                                SizedBox(
                                  width: 10.w,
                                ),
                                Obx(() {
                                  final added =
                                      controller.getSocial("Facebook") != null;
                                  return GestureDetector(
                                    onTap: () {
                                      Get.offNamed(Facebook.name);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              width: 1.0,
                                              color: Color(0xffDEDEDE))),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                                'assets/icons/facebook.svg'),
                                            SizedBox(
                                              width: 14.w,
                                            ),
                                            Text(
                                              added ? 'Added' : 'Add',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: added
                                                      ? Colors.green
                                                      : Colors.black),
                                            ),
                                            // Text(
                                            //   'Add',
                                            //   style: TextStyle(
                                            //       fontSize: 12,
                                            //       fontWeight: FontWeight.w400,
                                            //       color: Colors.black),
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Obx(() {
                                  final added =
                                      controller.getSocial("Twitter") != null;
                                  return GestureDetector(
                                    onTap: () {
                                      Get.offNamed(Twitter.name);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              width: 1.0,
                                              color: Color(0xffDEDEDE))),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                                'assets/icons/twitter-black.svg'),
                                            SizedBox(
                                              width: 14.h,
                                            ),
                                            Text(
                                              added ? 'Added' : 'Add',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: added
                                                      ? Colors.green
                                                      : Colors.black),
                                            ),
                                            // Text(
                                            //   'Add',
                                            //   style: TextStyle(
                                            //       fontSize: 12,
                                            //       fontWeight: FontWeight.w400,
                                            //       color: Colors.black),
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                })
                              ],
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
                            Text(
                              'Meeting Location',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            TextField(
                              controller: controller.location,
                              decoration: InputDecoration(
                                hintText: "Search or enter address",
                                hintStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400),
                                prefixIcon:
                                    Icon(Icons.search, color: Colors.grey),
                                border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Colors.blue, width: 0.5),
                                    borderRadius: BorderRadius.circular(10)),
                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color(0xffA7AFB4), width: 0.5),
                                    borderRadius: BorderRadius.circular(10)),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Colors.green, width: 0.5),
                                    borderRadius: BorderRadius.circular(10)),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 14),
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Text(
                              'Recommended: Choose a public location',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w400),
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
                            Text(
                              'Meeting Duration',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            GridView.count(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              crossAxisCount: 3, // 3 columns
                              crossAxisSpacing: 10, // Horizontal spacing
                              mainAxisSpacing: 10, // Vertical spacing
                              childAspectRatio: 3,
                              children: [
                                _buildDuration('1 hour'),
                                _buildDuration('2 hour'),
                                _buildDuration('3 hour'),
                                _buildDuration('4 hour'),
                                _buildDuration('5 hour'),
                                _buildDuration('6 hour'),
                              ],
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
                            Text(
                              'Safety Check-in',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            Text(
                              'We’ll ask you to confirm your safety every:',
                              style: TextStyle(
                                  color: Color(0xff6E6E6E),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            GridView.count(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              crossAxisCount: 4, // 3 columns
                              crossAxisSpacing: 10, // Horizontal spacing
                              mainAxisSpacing: 10, // Vertical spacing
                              childAspectRatio: 2,
                              children: [
                                _buildCheckIn('15min'),
                                _buildCheckIn('30min'),
                                _buildCheckIn('45min'),
                                _buildCheckIn('1 hour'),
                              ],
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
                            Text(
                              'Share with',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Obx(() {
                              if (contactController.contacts.isEmpty) {
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.primaryColor,
                                  ),
                                );
                              }

                              return Container(
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount:
                                        contactController.contacts.length,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (item, index) {
                                      final cont =
                                          contactController.contacts[index];

                                      return _buildShare('${cont.fullname}',
                                          '${cont.phoneNumber}');
                                    }),
                              );
                            }),
                            // _buildShare('Bestie', '+234 70 792 3678'),
                            // SizedBox(
                            //   height: 12.h,
                            // ),
                            // _buildShare('Sister Mary', '+234 70 792 3678'),
                            // SizedBox(
                            //   height: 12.h,
                            // ),
                            // _buildShare('Sister Peace', '+234 70 792 3678'),
                            SizedBox(
                              height: 15.h,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.offNamed(EmergencyContact.name);
                              },
                              child: DottedBorder(
                                // strokeCap: ,
                                color: Color(0xffD6D6D6),
                                strokeWidth: 1,
                                child: Container(
                                  width: double.infinity,
                                  height: 47.h,
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.add,
                                          size: 12,
                                          color: AppColors.primaryColor,
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        Text(
                                          'Add Emergency Contact',
                                          style: TextStyle(
                                              fontSize: 13,
                                              color: AppColors.primaryColor,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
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
                                  'Safety Tips',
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
                                        'Meet in a public place',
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
                                        'Tell multiple friends about your plans',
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
                                        'Keep your phone charged',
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
                                        'Trust your instincts',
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
                            SizedBox(
                              height: 15.h,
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
                        Get.toNamed(PreviewDetails.name);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF4D61FC),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        // padding: padding,
                      ),
                      child: Text(
                        'Review meeting details',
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
                  Center(
                    child: Text(
                      'Your emergency contacts will receive live updates during \nthe meeting',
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
