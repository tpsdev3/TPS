import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/user-onboarding/createPassword.dart';
import 'package:tps/screens/user-onboarding/name.dart';
import 'package:tps/utils/colors.dart';

class Age extends StatefulWidget {
  const Age({super.key});

  static String name = '/age';

  @override
  State<Age> createState() => _AgeState();
}

class _AgeState extends State<Age> {
  final controller = Get.put(AuthController());
  final String email = Get.arguments["email"];
  final String otp = Get.arguments["otp"];
  final String firstName = Get.arguments["firstName"];
  final String lastName = Get.arguments["lastName"];
  final String gender = Get.arguments["gender"];
  String? selectedAge;
  String? errorMessage;

  void _selectAge(String age) {
    setState(() {
      selectedAge = age;
      errorMessage = null;
    });

    print('age: $selectedAge');
  }

  void _continue() {
    if (selectedAge == null) {
      setState(() {
        errorMessage = 'Please select your age';
      });
    } else {
      Get.offNamed(CreatePassword.name);
    }
  }

  Widget _buildAgeOption(String age) {
    bool isSelected = selectedAge == age;
    return GestureDetector(
      onTap: () => _selectAge(age),
      child: Container(
        width: 150.w,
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
            age,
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
          "Please, verify your age to enter",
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
            "firstName": firstName,
            "lastName": lastName,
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
              //       Get.offNamed(Gender.name);
              //     },
              //     child: SvgPicture.asset('assets/icons/back-arrow.svg')),
              // SizedBox(
              //   height: 37.h,
              // ),
              // Text(
              //   'Please, verify your age to enter',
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
              Center(child: _buildAgeOption('I am under 13')),
              SizedBox(height: 25.h),
              Center(child: _buildAgeOption('I am over 13')),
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
                  if (selectedAge == null) {
                    Get.snackbar('Error', 'Please select your age',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.red,
                        colorText: Colors.white);
                  } else {
                    Get.offNamed(CreatePassword.name, arguments: {
                      "email": email,
                      "otp": otp,
                      "firstName": firstName,
                      "lastName": lastName,
                      "gender": gender,
                      "age": selectedAge == 'I am under 13'
                          ? 'under_13'
                          : 'over_13'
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
