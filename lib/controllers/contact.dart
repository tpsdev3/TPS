import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:tps/controllers/base_controller.dart';
import 'package:tps/providers/auth.dart';
import 'package:tps/providers/contact.dart';
import 'package:tps/providers/profile.dart';
import 'package:tps/screens/contact/trustedContact.dart';
import 'package:tps/screens/home/emergencyContact.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/utils/event.dart';
import 'package:tps/utils/ui_state.dart';

class ContactController extends BaseController<ContactProvider> {
  final pin = TextEditingController(text: '');

  final formKey = GlobalKey<FormState>();
  String error = '';
  final isLoading = false.obs;

  final storage = GetStorage();
  final RxList<ContactModel> contacts = <ContactModel>[].obs;
  final name = TextEditingController(text: '');
  final phone = TextEditingController(text: '');
  final email = TextEditingController(text: '');

  @override
  void onInit() {
    super.onInit();

    getContact();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  ContactProvider initProvider() {
    return ContactProvider();
  }

  @override
  UiState initState() {
    return BasicInformation();
  }

  @override
  void handleEvent(AppEvent event) {
    // TODO: implement handleEvent
  }

  void getContact() async {
    isLoading.value = true;
    try {
      final response = await provider.getContact();

      print('contactResponse: ${response.body}');

      print(
          "status: ${response.body['status']} (${response.body['status'].runtimeType})");

      if (response.body['status'] == 200) {
        final data = response.body['data'];

        if (data is List) {
          contacts.value = data
              .map(
                  (item) => ContactModel.fromJson(item as Map<String, dynamic>))
              .toList();

          print('contact list: ${contacts.value}');
        } else {
          print("⚠️ data is not a List: $data");
        }

        print('contact list: ${contacts.value}');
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

  void saveContact(String email, fullname, phoneNumber, relationship) async {
    isLoading.value = true;
    try {
      final response = await provider.saveContact(
          email, fullname, phoneNumber, relationship);

      print('save response: $response');

      if (response.body['status'] == 200) {
        Get.offNamed(EmergencyContact.name);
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

  void updateContact(
      String id, email, fullname, phoneNumber, relationship) async {
    isLoading.value = true;
    try {
      final response = await provider.updateContact(
          id, email, fullname, phoneNumber, relationship);

      if (response.body['status'] == 200) {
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

  void deleteContact(String id) async {
    isLoading.value = true;
    try {
      final response = await provider.deleteContact(id);

      if (response.body['status'] == 200) {
        Get.offAllNamed(Home.name);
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

  void verifyPIN(String pin) async {
    isLoading.value = true;
    try {
      final response = await provider.verifyPIN(pin);

      if (response.body['status'] == 200) {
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

class ContactModel {
  final String id;
  final String userId;
  final String email;
  final String phoneNumber;
  final String? fullname;
  final String? relationship;
  final String createdAt;
  final String updatedAt;

  ContactModel({
    required this.id,
    required this.userId,
    required this.email,
    required this.phoneNumber,
    required this.fullname,
    required this.relationship,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json['_id'],
      userId: json['userId'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      fullname: json['fullname'],
      relationship: json['relationship'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
