import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/auth.dart';
import 'package:tps/screens/forgot-password/verifyEmail.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/screens/onboarding/OnboardingScreen.dart';
import 'package:tps/screens/signup/Signup.dart';
import 'package:tps/utils/colors.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  static String name = '/login';

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final controller = Get.put(AuthController());
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 35.h,
              ),
              GestureDetector(
                  onTap: () => Get.offNamed(OnboardingScreen.name),
                  child: SvgPicture.asset('assets/icons/back-arrow.svg')),
              SizedBox(
                height: 37.h,
              ),
              Text(
                'Hey,\nWelcome Back 😊',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF000000),
                ),
              ),
              Text(
                'Login to continue',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF969696),
                ),
              ),
              SizedBox(
                height: 43.h,
              ),
              Text(
                "User name",
                style: TextStyle(
                  fontSize: 14,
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
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(
                height: 25.h,
              ),
              Text(
                "Password",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF454545),
                ),
              ),
              TextField(
                controller: controller.password,
                textAlign: TextAlign.start,
                obscureText: _obscureText,
                decoration: InputDecoration(
                  hintText: '**********',
                  hintStyle: TextStyle(
                    color: Color(0xffB2B6BB),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 12, right: 8),
                    child: SvgPicture.asset(
                      'assets/icons/password.svg',
                      width: 20,
                      height: 20,
                    ),
                  ),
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
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Color(0xffE1E1E1), width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(
                height: 11.h,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => Get.offNamed(VerifyEmail.name),
                  child: Text(
                    // textAlign: TextAlign.end,
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF000000),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 31.h,
              ),
              SizedBox(
                height: 28,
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
                          controller.login(
                              controller.email.text, controller.password.text);
                        },
                        // padding: EdgeInsets.symmetric(vertical: 10),
                        text: 'Login',
                      );
              }),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 1.5,
                    width: 110.w,
                    color: Color(0xFFD3D3D3),
                  ),
                  Text(
                    'or continue with',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF636363),
                    ),
                  ),
                  Container(
                    height: 1.5,
                    width: 110.w,
                    color: Color(0xFFD3D3D3),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.0),
                    color: Color(0xFF000000),
                    border: Border.all(width: 2, color: Color(0xFF5B5A5A))),
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF000000),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    // padding: padding,
                  ),
                  child: Text(
                    'G',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      // color: textColor,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Don\'t have an account? ',
                        style: TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w400,
                            fontSize: 13),
                      ),
                      TextSpan(
                        text: 'Sign up',
                        style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 13),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.offNamed(SignUp.name);
                          },
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }
}
