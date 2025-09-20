import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/controllers/contact.dart';
import 'package:tps/screens/contact/trustedContact.dart';
import 'package:tps/screens/home/emergencyContact.dart';
import 'package:tps/utils/colors.dart';

class ContactDetails extends StatefulWidget {
  const ContactDetails({super.key});

  static String name = '/contact-details';

  @override
  State<ContactDetails> createState() => _ContactDetailsState();
}

class _ContactDetailsState extends State<ContactDetails> {
  final controller = Get.put(ContactController());
  final ContactModel cont = Get.arguments as ContactModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 35.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap: () => Get.offNamed(
                          EmergencyContact.name,
                          arguments: cont,
                        ),
                    child: SvgPicture.asset('assets/icons/back-arrow.svg')),
                GestureDetector(
                    onTap: () {
                      controller.deleteContact(cont.id);
                    },
                    child: SvgPicture.asset('assets/icons/delete-icon.svg')),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Divider(
              color: Color(0xffEDEDED),
            ),
            SizedBox(
              height: 12.h,
            ),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: Color(0xffCDD3FF),
                    child: Text(
                      '${cont.fullname?[0].toUpperCase()}',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF000000),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    '${cont.fullname}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF000000),
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Text(
                    '${cont.relationship}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF959595),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Text(
                    '${cont.phoneNumber}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF959595),
                    ),
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  Text(
                    'Edit details',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
