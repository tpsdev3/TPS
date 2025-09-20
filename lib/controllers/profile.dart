import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:tps/controllers/base_controller.dart';
import 'package:tps/providers/auth.dart';
import 'package:tps/providers/profile.dart';
import 'package:tps/utils/event.dart';
import 'package:tps/utils/ui_state.dart';

class ProfileController extends BaseController<ProfileProvider> {
  final pin = TextEditingController(text: '');

  final formKey = GlobalKey<FormState>();
  String error = '';
  final isLoading = false.obs;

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
  ProfileProvider initProvider() {
    return ProfileProvider();
  }

  @override
  UiState initState() {
    return BasicInformation();
  }

  @override
  void handleEvent(AppEvent event) {
    // TODO: implement handleEvent
  }

  void getUser() async {
    isLoading.value = true;
    try {
      final response = await provider.getUser();

      if (response.statusCode == 200) {
        storage.write('user', response.body['data']);
        // Get.toNamed(SignUpOTPVerification.name, arguments: {
        //   'pinId': response.body['data']['otp']['id'],
        //   'phoneNumber': phone
        // });
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void setSOSPIN(String id, pin) async {
    isLoading.value = true;
    try {
      final response = await provider.setSOSPIN(id, pin);

      if (response.statusCode == 200) {
        storage.write('user', response.body['data']);
        // Get.toNamed(SignUpOTPVerification.name, arguments: {
        //   'pinId': response.body['data']['otp']['id'],
        //   'phoneNumber': phone
        // });
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void verifyPIN(String pin) async {
    isLoading.value = true;
    try {
      final response = await provider.verifyPIN(pin);

      if (response.statusCode == 200) {
        // Get.toNamed(SignUpOTPVerification.name, arguments: {
        //   'pinId': response.body['data']['otp']['id'],
        //   'phoneNumber': phone
        // });
      } else {
        Get.snackbar(
            'Error', response.body['message'] ?? 'Something went wrong');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }
}
