import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/meeting.dart';
import 'package:tps/screens/home/meetingDetails.dart';
import 'package:tps/utils/colors.dart';
// import 'package:dashed_border/dashed_border.dart';

class Instagram extends StatefulWidget {
  const Instagram({super.key});

  static String name = '/instagram';

  @override
  State<Instagram> createState() => _InstagramState();
}

final controller = Get.find<MeetingController>();
final TextEditingController usernameController = TextEditingController();

class _InstagramState extends State<Instagram> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: AppBar(
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              Get.offNamed(Meetingdetails.name);
            },
            child: Icon(Icons.arrow_back_ios)),
        title: Text(
          'Verify on Instagram',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Color(0xffffffff),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              SizedBox(
                height: 12,
              ),
              Expanded(
                  child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset('assets/icons/instagram.svg'),
                      SizedBox(
                        width: 10.w,
                      ),
                      Text(
                        'Share their instagram profile',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w500),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      hintText: "Enter their instagram username",
                      hintStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w400),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.blue, width: 0.5),
                          borderRadius: BorderRadius.circular(10)),
                      enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Color(0xffA7AFB4), width: 0.5),
                          borderRadius: BorderRadius.circular(10)),
                      focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.green, width: 0.5),
                          borderRadius: BorderRadius.circular(10)),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Color(0xffEEF4FF),
                        borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset('assets/icons/lock.svg'),
                              SizedBox(
                                width: 5.w,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Privacy Protected',
                                    style: TextStyle(
                                        color: AppColors.primaryColor,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'They won\'t know you verified their profile. \nYour search is completely private.',
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  PrimaryButton(
                    fitWidth: true,
                    onPressed: () {
                      if (usernameController.text.isNotEmpty) {
                        controller.setSocial(
                            "Instagram", usernameController.text);
                      }
                      Get.offNamed(Meetingdetails.name);
                    },
                    // padding: EdgeInsets.symmetric(vertical: 10),
                    text: 'Done',
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}
