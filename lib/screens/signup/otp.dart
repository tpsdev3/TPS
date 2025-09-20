import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/onboarding/OnboardingScreen.dart';
import 'package:tps/screens/signup/Signup.dart';
import 'package:tps/screens/user-onboarding/legal.dart';
import 'package:tps/screens/user-onboarding/name.dart';
import 'package:tps/utils/colors.dart';

class SignUpOTP extends StatefulWidget {
  const SignUpOTP({super.key});

  static String name = '/otp';

  @override
  State<SignUpOTP> createState() => _OTPState();
}

class _OTPState extends State<SignUpOTP> {
  final controller = Get.put(AuthController());
  final String email = Get.arguments["email"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Verify your email",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(SignUp.name),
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
                  "Please enter the 4 digit code sent to \n${email}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF000000),
                  ),
                ),
              ),
              SizedBox(
                height: 50.h,
              ),
              PinCodeTextField(
                controller: controller.otp,
                appContext: context,
                length: 4,
                obscureText: false,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  borderWidth: 5.5,
                  fieldHeight: 50,
                  fieldWidth: 50,
                  activeFillColor: Color(0xffE5E5E5),
                  activeColor: Color(0xffE5E5E5),
                  selectedColor: Color(0xffE5E5E5),
                  inactiveColor: Color(0xffE5E5E5),
                  inactiveBorderWidth: 1.0,
                  activeBorderWidth: 1.0,
                  selectedBorderWidth: 1.0,
                ),
                textStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                animationDuration: Duration(milliseconds: 300),
                enableActiveFill: false,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                // controller: otpController,
                keyboardType: TextInputType.number,
                // onCompleted: (value) {
                //   Get.offNamed(Basicinformation.name);
                // },
                onChanged: (value) {
                  controller.otp.text = value;
                  controller.otpValue.value = value;
                },
              ),
              SizedBox(
                height: 50.h,
              ),
              Obx(() {
                return controller.isResendLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      )
                    : InkWell(
                        onTap: () {
                          controller.resendOTP(email);
                        },
                        child: Center(
                          child: Text(
                            "Resend Code",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF000000),
                                decoration: TextDecoration.underline),
                          ),
                        ),
                      );
              }),
              SizedBox(
                height: 80.h,
              ),
              // Obx(() {
              //   if (controller.otp.text.isEmpty) {
              //     return const SizedBox.shrink();
              //   }
              //   return controller.isLoading.value
              //       ? const Center(
              //           child: CircularProgressIndicator(
              //             color: AppColors.primaryColor,
              //           ),
              //         )
              //       : PrimaryButton(
              //           fitWidth: true,
              //           onPressed: () {
              //             controller.verifyOTP(email, controller.otp.text);
              //             // Get.offNamed(Name.name);
              //           },
              //           // padding: EdgeInsets.symmetric(vertical: 10),
              //           text: 'Verify',
              //         );
              // })
              Obx(() {
                if (controller.otpValue.value.isEmpty) {
                  return const SizedBox.shrink();
                }
                return controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                            color: AppColors.primaryColor))
                    : PrimaryButton(
                        fitWidth: true,
                        onPressed: () {
                          controller.verifyOTP(
                              email, controller.otpValue.value);
                        },
                        text: 'Verify',
                      );
              })
            ],
          ),
        ),
      )),
    );
  }
}
