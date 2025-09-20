import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/forgot-password/otp.dart';
import 'package:tps/screens/login/login.dart';
import 'package:tps/screens/user-onboarding/age.dart';
import 'package:tps/utils/colors.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  static String name = '/verify-email';

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  final controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Forgot Password",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(Login.name),
        ),
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 50.h,
              ),
              Center(
                child: Text(
                  "Please enter your email address to \nreceive a verification code",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF000000),
                  ),
                ),
              ),
              SizedBox(
                height: 100.h,
              ),
              TextField(
                controller: controller.email,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'Type email',
                  hintStyle: TextStyle(
                      color: Color(0xffA4A4A4),
                      fontSize: 20,
                      fontWeight: FontWeight.w400),
                  enabledBorder: UnderlineInputBorder(
                    // Normal state
                    borderSide: BorderSide(color: Colors.grey, width: 0.5),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    // When focused
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  border: UnderlineInputBorder(), // Default border
                ),
              ),
              SizedBox(
                height: 111.h,
              ),
              Obx(() {
                return controller.isResendLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      )
                    : PrimaryButton(
                        fitWidth: true,
                        onPressed: () {
                          // Get.offNamed(OTP.name);
                          controller.requestOTP(
                              controller.email.text, "forgot_password");
                        },
                        // padding: EdgeInsets.symmetric(vertical: 10),
                        text: 'Send',
                      );
              })
            ],
          ),
        ),
      )),
    );
  }
}
