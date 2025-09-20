import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/user-onboarding/age.dart';
import 'package:tps/utils/colors.dart';

class CreatePassword extends StatefulWidget {
  const CreatePassword({super.key});

  static String name = '/create-password';

  @override
  State<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends State<CreatePassword> {
  final controller = Get.put(AuthController());
  final String email = Get.arguments["email"];
  final String otp = Get.arguments["otp"];
  final String firstName = Get.arguments["firstName"];
  final String lastName = Get.arguments["lastName"];
  final String gender = Get.arguments["gender"];
  final String age = Get.arguments["age"];

  @override
  Widget build(BuildContext context) {
    print('age: $age');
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
            GestureDetector(
                onTap: () {
                  Get.offNamed(Age.name, arguments: {
                    "email": email,
                    "otp": otp,
                    "firstName": firstName,
                    "lastName": lastName,
                    "gender": gender
                  });
                },
                child: SvgPicture.asset('assets/icons/back-arrow.svg')),
            SizedBox(
              height: 37.h,
            ),
            Text(
              'Create Password',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF000000),
              ),
            ),
            SizedBox(
              height: 43.h,
            ),
            TextField(
              controller: controller.password,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: 'Type password',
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
              return controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    )
                  : PrimaryButton(
                      fitWidth: true,
                      onPressed: () {
                        // print('email: $email');
                        // print('otp: $otp');
                        // print('firstName: $firstName');
                        // print('lastName: $lastName');
                        // print('gender: $gender');
                        // print('otp: $otp');
                        // print('age: $age');
                        controller.onboard(email, otp, firstName, lastName,
                            gender, controller.password.text, age);
                        // Get.offNamed(EmptyContact.name);
                      },
                      // padding: EdgeInsets.symmetric(vertical: 10),
                      text: 'Continue',
                    );
            })
          ],
        ),
      )),
    );
  }
}
