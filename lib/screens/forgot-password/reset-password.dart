import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/forgot-password/otp.dart';
import 'package:tps/screens/forgot-password/password-success.dart';
import 'package:tps/screens/user-onboarding/age.dart';
import 'package:tps/utils/colors.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  static String name = '/reset-password';

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final controller = Get.put(AuthController());
  final String email = Get.arguments["email"];
  final String otp = Get.arguments["otp"];

  bool _obscureText = true;
  bool _obscureText2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Reset Password",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(OTP.name, arguments: {"email": email}),
        ),
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 50.h,
            ),
            Center(
              child: Text(
                "Your new password must be different \nfrom previously used password",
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
            TextField(
              controller: controller.password,
              obscureText: _obscureText,
              textAlign: TextAlign.left,
              decoration: InputDecoration(
                hintText: 'New Password',
                hintStyle: TextStyle(
                    color: Color(0xffA4A4A4),
                    fontSize: 20,
                    fontWeight: FontWeight.w400),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility : Icons.visibility_off,
                    color: Color(0xffB8C4CE),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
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
              height: 20.h,
            ),
            TextField(
              controller: controller.confirm_password,
              obscureText: _obscureText2,
              textAlign: TextAlign.left,
              decoration: InputDecoration(
                hintText: 'Confirm Password',
                hintStyle: TextStyle(
                    color: Color(0xffA4A4A4),
                    fontSize: 20,
                    fontWeight: FontWeight.w400),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText2 ? Icons.visibility : Icons.visibility_off,
                    color: Color(0xffB8C4CE),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText2 = !_obscureText2;
                    });
                  },
                ),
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
              height: 100.h,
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
                        controller.resetPassword(
                            controller.password.text,
                            controller.confirm_password.text,
                            email,
                            "forgot_password",
                            otp);
                      },
                      // padding: EdgeInsets.symmetric(vertical: 10),
                      text: 'Save',
                    );
            })
          ],
        ),
      )),
    );
  }
}
