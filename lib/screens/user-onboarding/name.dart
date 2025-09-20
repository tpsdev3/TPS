import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/signup/Signup.dart';
import 'package:tps/screens/signup/otp.dart';
import 'package:tps/screens/user-onboarding/gender.dart';
import 'package:tps/utils/colors.dart';

class Name extends StatefulWidget {
  const Name({super.key});

  static String name = '/name';

  @override
  State<Name> createState() => _NameState();
}

class _NameState extends State<Name> {
  final controller = Get.put(AuthController());
  final String email = Get.arguments["email"];
  final String otp = Get.arguments["otp"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "What is your name?",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(SignUpOTP.name,
              arguments: {"email": email, "otp": otp}),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 35.h,
              ),
              // GestureDetector(
              //     onTap: () {
              //       Get.offNamed(SignUp.name);
              //     },
              //     child: SvgPicture.asset('assets/icons/back-arrow.svg')),
              // SizedBox(
              //   height: 37.h,
              // ),
              // Text(
              //   'What is your name?',
              //   style: TextStyle(
              //     fontSize: 20,
              //     fontWeight: FontWeight.w700,
              //     color: const Color(0xFF000000),
              //   ),
              // ),
              // SizedBox(
              //   height: 43.h,
              // ),
              TextField(
                controller: controller.firstName,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'First Name',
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
                height: 25.h,
              ),
              TextField(
                controller: controller.lastName,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'Last Name',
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
              PrimaryButton(
                fitWidth: true,
                onPressed: () {
                  Get.offNamed(Gender.name, arguments: {
                    "email": email,
                    "otp": otp,
                    "firstName": controller.firstName.text,
                    "lastName": controller.lastName.text
                  });
                },
                // padding: EdgeInsets.symmetric(vertical: 10),
                text: 'Continue',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
