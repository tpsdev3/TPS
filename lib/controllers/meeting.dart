import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:tps/controllers/base_controller.dart';
import 'package:tps/providers/auth.dart';
import 'package:tps/providers/contact.dart';
import 'package:tps/providers/meeting.dart';
import 'package:tps/providers/profile.dart';
import 'package:tps/utils/event.dart';
import 'package:tps/utils/ui_state.dart';

class MeetingController extends BaseController<MeetingProvider> {
  final pin = TextEditingController(text: '');

  final formKey = GlobalKey<FormState>();
  String error = '';
  final isLoading = false.obs;

  final storage = GetStorage();

  final name = TextEditingController(text: '');
  final location = TextEditingController(text: '');
  var duration = ''.obs;
  var checkins = ''.obs;
  var selectedContact = ''.obs;

  var photoImage = Rx<File?>(null);
  var socials = <String, String>{}.obs;
  var instagramLink = ''.obs;
  var facebookLink = ''.obs;
  var twitterLink = ''.obs;

  void setSocial(String platform, String link) {
    socials[platform] = link;
  }

  String? getSocial(String platform) {
    return socials[platform];
  }

  void setPhoto(File file) {
    photoImage.value = file;
  }

  void setInstagram(String link) {
    instagramLink.value = link;
  }

  void setFacebook(String link) {
    facebookLink.value = link;
  }

  void setTwitter(String link) {
    twitterLink.value = link;
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  MeetingProvider initProvider() {
    return MeetingProvider();
  }

  @override
  UiState initState() {
    return BasicInformation();
  }

  @override
  void handleEvent(AppEvent event) {
    // TODO: implement handleEvent
  }

  void getMeetings(String page, limit) async {
    isLoading.value = true;
    try {
      final response = await provider.getMeetings(page, limit);

      if (response.statusCode == 200) {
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

  void createMeeting(String email, fullname, phoneNumber, relationship) async {
    isLoading.value = true;
    try {
      final response = await provider.createMeeting(
          email, fullname, phoneNumber, relationship);

      if (response.statusCode == 200) {
        // storage.write('user', response.body['data']);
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

  void viewMeeting(String id) async {
    isLoading.value = true;
    try {
      final response = await provider.viewMeeting(id);

      if (response.statusCode == 200) {
        // storage.write('user', response.body['data']);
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

  void updateMeeting(String id) async {
    isLoading.value = true;
    try {
      final response = await provider.updateMeeting(id);

      if (response.statusCode == 200) {
        // storage.write('user', response.body['data']);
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
