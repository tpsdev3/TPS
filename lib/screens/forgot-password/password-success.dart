import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/login/login.dart';
import 'package:tps/screens/user-onboarding/age.dart';
import 'package:tps/utils/colors.dart';

class PasswordSuccess extends StatefulWidget {
  const PasswordSuccess({super.key});

  static String name = '/password-success';

  @override
  State<PasswordSuccess> createState() => _PasswordSuccessState();
}

class _PasswordSuccessState extends State<PasswordSuccess> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 70.h,
            ),
            SvgPicture.asset('assets/icons/success.svg'),
            SizedBox(
              height: 10.h,
            ),
            Text(
              "Password Changed",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF000000),
              ),
            ),
            Text(
              "Your password has been changed \nsuccessfully",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF7B7B7B),
              ),
            ),
            SizedBox(
              height: 100.h,
            ),
            PrimaryButton(
              fitWidth: true,
              onPressed: () {
                Get.offNamed(Login.name);
              },
              // padding: EdgeInsets.symmetric(vertical: 10),
              text: 'Back to login',
            ),
          ],
        ),
      )),
    );
  }
}
