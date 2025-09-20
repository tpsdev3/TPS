import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:tps/controllers/base_controller.dart';
import 'package:tps/providers/auth.dart';
import 'package:tps/screens/forgot-password/otp.dart';
import 'package:tps/screens/forgot-password/password-success.dart';
import 'package:tps/screens/forgot-password/reset-password.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/screens/login/login.dart';
import 'package:tps/screens/signup/otp.dart';
import 'package:tps/screens/user-onboarding/name.dart';
import 'package:tps/utils/event.dart';
import 'package:tps/utils/ui_state.dart';

class AuthController extends BaseController<AuthProvider> {
  final email = TextEditingController(text: '');
  final otp = TextEditingController(text: '');
  final firstName = TextEditingController(text: '');
  final lastName = TextEditingController(text: '');
  final gender = TextEditingController(text: '');
  final password = TextEditingController(text: '');
  final confirm_password = TextEditingController(text: '');
  final ageGroup = TextEditingController(text: '');
  final formKey = GlobalKey<FormState>();
  String error = '';
  final isLoading = false.obs;
  final isResendLoading = false.obs;
  var otpValue = ''.obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();

    // firstName.dispose();
    // middleName.dispose();
    // surname.dispose();
    // email.dispose();
    // phoneNumber.dispose();
    // username.dispose();
    // password.dispose();
    // confirmPassword.dispose();
    // referral.dispose();
  }

  @override
  AuthProvider initProvider() {
    return AuthProvider();
  }

  @override
  UiState initState() {
    return BasicInformation();
  }

  @override
  void handleEvent(AppEvent event) {
    // TODO: implement handleEvent
  }

  void login(String email, password) async {
    isLoading.value = true;
    try {
      final response = await provider.login(email, password);

      if (response.statusCode == 200) {
        storage.write('token', response.body['data']['token']);
        storage.write('user', response.body['data']);

        Get.offNamed(Home.name);
        // Get.toNamed(SignUpOTPVerification.name, arguments: {
        //   'pinId': response.body['data']['otp']['id'],
        //   'phoneNumber': phone
        // });
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void requestOTP(String email, purpose) async {
    isResendLoading.value = true;
    try {
      final response = await provider.requestOTP(email, purpose);

      if (response.statusCode == 200) {
        Get.snackbar('Success', response.body['message'],
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
        Get.offNamed(OTP.name, arguments: {"email": email});
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isResendLoading.value = false;
    }
  }

  void verifyOTP(String email, otp) async {
    isLoading.value = true;
    try {
      final response = await provider.verifyOTP(email, otp);

      if (response.statusCode == 200) {
        Get.snackbar('Success', response.body['message'],
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
        Get.toNamed(Name.name, arguments: {"email": email, "otp": otp});
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  void verifyOTP2(String email, otp) async {
    isLoading.value = true;
    try {
      final response = await provider.verifyOTP2(email, otp);

      if (response.statusCode == 200) {
        Get.snackbar('Success', response.body['message'],
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
        Get.toNamed(ResetPassword.name,
            arguments: {"email": email, "otp": otp});
        // Get.toNamed(Name.name, arguments: {"email": email, "otp": otp});
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  void signUp(String email) async {
    isLoading.value = true;
    try {
      final response = await provider.signUp(email);

      print('response: ${response.body}');

      if (response.statusCode == 200) {
        Get.snackbar('Success', response.body['message'],
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
        Get.toNamed(SignUpOTP.name, arguments: {"email": email});
        // Get.toNamed(SignUpOTPVerification.name, arguments: {
        //   'pinId': response.body['data']['otp']['id'],
        //   'phoneNumber': phone
        // });
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      // Get.snackbar('Error', 'Something went wrong');
      Get.snackbar('Error', 'Something went wrong',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  void resendOTP(String email) async {
    isLoading.value = true;
    try {
      final response = await provider.resendOTP(email);

      print('response: ${response.body}');

      if (response.statusCode == 200) {
        Get.snackbar('Success', response.body['message'],
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void onboard(String email, otp, firstName, lastName, gender, password,
      ageGroup) async {
    isLoading.value = true;

    print('email: $email');
    print('otp: $otp');
    print('firstName: $firstName');
    print('lastName: $lastName');
    print('gender: $gender');
    print('password: $password');
    print('age: $ageGroup');

    try {
      final response = await provider.signup(email, otp.toString(), firstName,
          lastName, gender, password, ageGroup);

      print(response.status);
      print('response: ${response.body}');

      if (response.statusCode == 200) {
        Get.snackbar('Success', response.body['message'],
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);

        Get.offNamed(Login.name);
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);

        // Get.offNamed(Login.name);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void resetPassword(
      String password, confirmPassword, email, purpose, otp) async {
    isLoading.value = true;

    print("password: $password");
    print("confirmPassword: $confirmPassword");
    print("email: $email");
    print("purpose: $purpose");
    print("otp: $otp");

    try {
      final response = await provider.resetPassword(
          password, confirmPassword, email, purpose, otp);

      print(response.status);
      print('response: ${response.body}');

      if (response.statusCode == 200) {
        // Get.snackbar('Success', response.body['message'],
        //     snackPosition: SnackPosition.BOTTOM,
        //     backgroundColor: Colors.green,
        //     colorText: Colors.white);

        Get.offNamed(PasswordSuccess.name);
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }
}
