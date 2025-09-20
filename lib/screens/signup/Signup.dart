import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/onboarding/OnboardingScreen.dart';
import 'package:tps/screens/signup/otp.dart';
import 'package:tps/screens/user-onboarding/legal.dart';
import 'package:tps/screens/user-onboarding/name.dart';
import 'package:tps/utils/colors.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  static String name = '/signup';

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final controller = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "What is your email?",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(OnboardingScreen.name),
        ),
      ),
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
            Text(
              "Email Address",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF454545),
              ),
            ),
            TextField(
              controller: controller.email,
              textAlign: TextAlign.start,
              decoration: InputDecoration(
                hintText: 'email@example.com',
                hintStyle: TextStyle(
                  color: Color(0xffB2B6BB),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 12, right: 8),
                  child: SvgPicture.asset(
                    'assets/icons/email.svg',
                    width: 20,
                    height: 20,
                  ),
                ),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xffE1E1E1), width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xffE1E1E1), width: 2),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(
              height: 31.h,
            ),
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'By tapping continue, you agree to our \n',
                      style: TextStyle(
                          color: Color(0xFF000000),
                          fontWeight: FontWeight.w400,
                          fontSize: 12),
                    ),
                    TextSpan(
                      text: 'Terms of use ',
                      style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 13),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.offNamed(LegalInformationScreen.name);
                        },
                    ),
                    TextSpan(
                      text: 'and ',
                      style: TextStyle(
                          color: Color(0xFF000000),
                          fontWeight: FontWeight.w400,
                          fontSize: 12),
                    ),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 13),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.offNamed(LegalInformationScreen.name);
                        },
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 111.h,
            ),
            Obx(() {
              return controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    )
                  : PrimaryButton(
                      fitWidth: true,
                      onPressed: () {
                        if (controller.email.text.isEmpty) {
                          Get.snackbar(
                            'Error',
                            'Email can\'t be empty',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white,
                          );
                        }

                        controller.signUp(controller.email.text);

                        // Get.offNamed(OTP.name);
                      },
                      // padding: EdgeInsets.symmetric(vertical: 10),
                      text: 'Continue',
                    );
            }),
          ],
        ),
      )),
    );
  }
}
