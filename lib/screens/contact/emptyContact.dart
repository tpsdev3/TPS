import 'dart:io';

// import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/screens/contact/addContact.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/screens/user-onboarding/createPassword.dart';
import 'package:tps/utils/colors.dart';

class EmptyContact extends StatefulWidget {
  const EmptyContact({super.key});

  static String name = '/empty-contact';

  @override
  State<EmptyContact> createState() => _EmptyContactState();
}

class _EmptyContactState extends State<EmptyContact> {
  // List<Contact> _contacts = [];

  // Future<void> _getContacts() async {
  //   var status = await Permission.contacts.status;
  //   if (!status.isGranted) {
  //     status = await Permission.contacts.request();
  //     if (!status.isGranted) {
  //       Get.snackbar('Permission Denied', 'Please enable contacts permission');
  //       return;
  //     }
  //   }

  //   final List<Contact> fetchedContacts = await ContactsService.getContacts();
  //   setState(() {
  //     _contacts = fetchedContacts;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Add Trusted Contacts",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(Home.name),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                "Skip",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF828282),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(
            //   height: 35.h,
            // ),
            // GestureDetector(
            //     onTap: () {
            //       Get.offNamed(CreatePassword.name);
            //     },
            //     child: SvgPicture.asset('assets/icons/back-arrow.svg')),
            // SizedBox(
            //   height: 37.h,
            // ),
            // Text(
            //   'Add Trusted Contacts',
            //   style: TextStyle(
            //     fontSize: 20,
            //     fontWeight: FontWeight.w700,
            //     color: const Color(0xFF000000),
            //   ),
            // ),
            // SizedBox(
            //   height: 10.h,
            // ),
            Expanded(
              child: Container(),
            ),
            // SizedBox(
            //   height: 200.h,
            // ),
            Column(
              children: [
                SizedBox(
                  height: 70.h,
                ),
                Image.asset(
                  'assets/images/user.png',
                ),
                const Center(
                  child: Text(
                    'No contact added',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF000000),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'TPS needs you to add at least one person that we\ncan notify in case of an emergency',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF525252),
                    ),
                  ),
                ),
                SizedBox(
                  height: 130.h,
                ),
                PrimaryButton(
                  fitWidth: true,
                  onPressed: () {
                    Get.offNamed(AddContact.name);
                  },
                  // padding: EdgeInsets.symmetric(vertical: 10),
                  text: 'Add contact',
                ),
                // SizedBox(
                //   height: 36.h,
                // ),
                // Center(
                //   child: GestureDetector(
                //     onTap: () {
                //       Get.offNamed(AddContact.name);
                //     },
                //     child: Text(
                //       'Add manually',
                //       style: TextStyle(
                //         fontSize: 15,
                //         fontWeight: FontWeight.w700,
                //         color: AppColors.primaryColor,
                //       ),
                //     ),
                //   ),
                // ),
                SizedBox(
                  height: 30.h,
                ),
              ],
            ),
            // Expanded(
            //   child: _contacts.isEmpty
            //       ? Column(
            //           children: [
            //             SizedBox(
            //               height: 200.h,
            //             ),
            //             const Center(
            //               child: Text(
            //                 'No contact added',
            //                 style: TextStyle(
            //                   fontSize: 20,
            //                   fontWeight: FontWeight.w400,
            //                   color: Color(0xFF000000),
            //                 ),
            //               ),
            //             ),
            //             Center(
            //               child: Text(
            //                 textAlign: TextAlign.center,
            //                 'TPS needs you to add at least one person that we\ncan notify in case of an emergency',
            //                 style: TextStyle(
            //                   fontSize: 14,
            //                   fontWeight: FontWeight.w400,
            //                   color: const Color(0xFF525252),
            //                 ),
            //               ),
            //             ),
            //             SizedBox(
            //               height: 180.h,
            //             ),
            //             PrimaryButton(
            //               fitWidth: true,
            //               onPressed: _getContacts,
            //               // padding: EdgeInsets.symmetric(vertical: 10),
            //               text: 'Add from contacts',
            //             ),
            //             SizedBox(
            //               height: 36.h,
            //             ),
            //             Center(
            //               child: GestureDetector(
            //                 onTap: () {
            //                   Get.offNamed(AddContact.name);
            //                 },
            //                 child: Text(
            //                   'Add manually',
            //                   style: TextStyle(
            //                     fontSize: 15,
            //                     fontWeight: FontWeight.w700,
            //                     color: AppColors.primaryColor,
            //                   ),
            //                 ),
            //               ),
            //             ),
            //             SizedBox(
            //               height: 60.h,
            //             ),
            //           ],
            //         )
            //       : ListView.builder(
            //           itemCount: _contacts.length,
            //           itemBuilder: (context, index) {
            //             final contact = _contacts[index];
            //             return ListTile(
            //               leading: CircleAvatar(
            //                 backgroundColor: AppColors.primaryColor,
            //                 child: Text(
            //                   contact.displayName != null
            //                       ? contact.displayName![0]
            //                       : "?",
            //                   style: TextStyle(color: Colors.white),
            //                 ),
            //               ),
            //               title: Text(contact.displayName ?? "No Name"),
            //               subtitle: contact.phones!.isNotEmpty
            //                   ? Text(contact.phones!.first.value ?? "")
            //                   : const Text("No phone number"),
            //             );
            //           },
            //         ),
            // ),

            // Expanded(child: Container()),
            // Center(
            //   child: Text(
            //     'No contact added',
            //     style: TextStyle(
            //       fontSize: 20,
            //       fontWeight: FontWeight.w400,
            //       color: const Color(0xFF000000),
            //     ),
            //   ),
            // ),
            // Center(
            //   child: Text(
            //     textAlign: TextAlign.center,
            //     'TPS needs you to add at least one person that we\ncan notify in case of an emergency',
            //     style: TextStyle(
            //       fontSize: 14,
            //       fontWeight: FontWeight.w400,
            //       color: const Color(0xFF525252),
            //     ),
            //   ),
            // ),
            // ListView.builder(
            //   itemCount: _contacts.length,
            //   itemBuilder: (context, index) {
            //     final contact = _contacts[index];
            //     return ListTile(
            //       leading: CircleAvatar(
            //         backgroundColor: AppColors.primaryColor,
            //         child: Text(
            //           contact.displayName != null
            //               ? contact.displayName![0]
            //               : "?",
            //           style: TextStyle(color: Colors.white),
            //         ),
            //       ),
            //       title: Text(contact.displayName ?? "No Name"),
            //       subtitle: contact.phones!.isNotEmpty
            //           ? Text(contact.phones!.first.value ?? "")
            //           : const Text("No phone number"),
            //     );
            //   },
            // ),

            // _contacts.isEmpty
            //     ? SizedBox()
            //     : SizedBox(
            //         height: 36.h,
            //       ),
            // _contacts.isEmpty
            //     ? SizedBox()
            //     : Center(
            //         child: GestureDetector(
            //           onTap: () {
            //             Get.offNamed(AddContact.name);
            //           },
            //           child: Text(
            //             'Add manually',
            //             style: TextStyle(
            //               fontSize: 15,
            //               fontWeight: FontWeight.w700,
            //               color: AppColors.primaryColor,
            //             ),
            //           ),
            //         ),
            //       ),

            SizedBox(
              height: 20.h,
            ),

            if (Platform.isIOS)
              Container(
                width: 132.91.w,
                height: 4.55.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F9FD),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            if (Platform.isIOS)
              SizedBox(
                height: 10,
              ),
          ],
        ),
      )),
    );
  }
}
