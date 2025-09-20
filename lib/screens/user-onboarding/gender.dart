import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/user-onboarding/age.dart';
import 'package:tps/screens/user-onboarding/name.dart';
import 'package:tps/utils/colors.dart';

class Gender extends StatefulWidget {
  const Gender({super.key});

  static String name = '/gender';

  @override
  State<Gender> createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  final controller = Get.put(AuthController());
  final String email = Get.arguments["email"];
  final String otp = Get.arguments["otp"];
  final String firstName = Get.arguments["firstName"];
  final String lastName = Get.arguments["lastName"];

  String? selectedGender;
  String? errorMessage;

  void _selectGender(String gender) {
    setState(() {
      selectedGender = gender;
      errorMessage = null;
    });

    print('gender: $selectedGender');
  }

  void _continue() {
    if (selectedGender == null) {
      setState(() {
        errorMessage = 'Please select your gender';
      });
    } else {
      Get.offNamed(Age.name);
    }
  }

  Widget _buildGenderOption(String gender) {
    bool isSelected = selectedGender == gender;
    return GestureDetector(
      onTap: () => _selectGender(gender),
      child: Container(
        width: 124.w,
        height: 46.h,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : Colors.transparent, // Change background color when selected
          border: Border.all(
              width: 1.0,
              color: isSelected ? AppColors.primaryColor : Colors.black),
        ),
        child: Center(
          child: Text(
            gender,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: isSelected
                  ? Colors.white
                  : Colors.black, // Change text color when selected
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "What is your gender?",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(Name.name, arguments: {
            "email": email,
            "otp": otp,
            // "firstName": firstName,
            // "lastName": lastName
          }),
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
              //       Get.offNamed(Name.name);
              //     },
              //     child: SvgPicture.asset('assets/icons/back-arrow.svg')),
              // SizedBox(
              //   height: 37.h,
              // ),
              // Text(
              //   'What is your gender?',
              //   style: TextStyle(
              //     fontSize: 20,
              //     fontWeight: FontWeight.w700,
              //     color: const Color(0xFF000000),
              //   ),
              // ),
              Center(
                child: Text(
                  'Let’s personalize the app for you',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF969696),
                  ),
                ),
              ),
              SizedBox(
                height: 43.h,
              ),
              Center(child: _buildGenderOption('Male')),
              SizedBox(height: 25.h),
              Center(child: _buildGenderOption('Female')),
              if (errorMessage != null) ...[
                SizedBox(height: 10.h),
                Center(
                  child: Text(
                    errorMessage!,
                    style: TextStyle(color: Colors.red, fontSize: 14.sp),
                  ),
                ),
              ],
              SizedBox(
                height: 111.h,
              ),
              PrimaryButton(
                fitWidth: true,
                onPressed: () {
                  if (selectedGender == null) {
                    Get.snackbar('Error', 'Please select your gender',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.red,
                        colorText: Colors.white);
                  } else {
                    Get.offNamed(Age.name, arguments: {
                      "email": email,
                      "otp": otp,
                      "firstName": firstName,
                      "lastName": lastName,
                      "gender": selectedGender?.toLowerCase()
                    });
                  }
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
