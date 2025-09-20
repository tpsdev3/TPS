import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/contact.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/contact/trustedContact.dart';
import 'package:tps/screens/home/emergencyContact.dart';
import 'package:tps/utils/colors.dart';

class AddContact extends StatefulWidget {
  const AddContact({super.key});

  static String name = '/add-contact';

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  final controller = Get.put(ContactController());

  String? selecetedRelationship = "Select relationship";

  final List<Map<String, String>> countries = [
    {"name": "Select relationship"},
    {"name": "Family member"},
    {"name": "Friend"},
    {"name": "Partner"},
    {"name": "Roommate"},
    {"name": "Colleague"},
    {"name": "Other"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Add Contacts",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(EmergencyContact.name),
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
            SizedBox(
              height: 35.h,
            ),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Full name",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF454545),
                  ),
                ),
                TextField(
                  textAlign: TextAlign.start,
                  controller: controller.name,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    hintText: 'Enter their full name',
                    hintStyle: TextStyle(
                      color: Color(0xffB2B6BB),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    // prefixIcon: Padding(
                    //   padding: const EdgeInsets.only(left: 12, right: 8),
                    //   child: SvgPicture.asset(
                    //     'assets/icons/email.svg',
                    //     width: 20,
                    //     height: 20,
                    //   ),
                    // ),
                    // contentPadding:
                    //     EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          BorderSide(color: Color(0xffE1E1E1), width: 1),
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
                  "Phone number",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF454545),
                  ),
                ),
                TextField(
                  textAlign: TextAlign.start,
                  controller: controller.phone,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: '+234 001 0003',
                    hintStyle: TextStyle(
                      color: Color(0xffB2B6BB),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 18, right: 10),
                      child: SvgPicture.asset(
                        'assets/icons/phone.svg',
                        width: 10,
                        height: 10,
                      ),
                    ),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          BorderSide(color: Color(0xffE1E1E1), width: 1),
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
                  "Email Address",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF454545),
                  ),
                ),
                TextField(
                  textAlign: TextAlign.start,
                  controller: controller.email,
                  keyboardType: TextInputType.emailAddress,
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
                      borderSide:
                          BorderSide(color: Color(0xffE1E1E1), width: 1),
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
                DropdownButtonFormField<String>(
                  value: selecetedRelationship,
                  items: countries.map((country) {
                    return DropdownMenuItem<String>(
                      value: country["name"],
                      child: Row(
                        children: [
                          Text(
                            country["name"]!,
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff212934)),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selecetedRelationship = value;
                    });
                  },
                  menuMaxHeight: 300,
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Color(0xffE1E1E1), width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Color(0xffE1E1E1), width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    border: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Color(0xffE1E1E1), width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            )),

            // Container(
            //   decoration: BoxDecoration(
            //     border:
            //         Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
            //   ),
            //   padding: EdgeInsets.symmetric(vertical: 5.h),
            //   child: Row(
            //     children: [
            //       Container(
            //         padding: EdgeInsets.only(bottom: 5.h),
            //         child: Text(
            //           "🇳🇬 +234 | ",
            //           style: TextStyle(
            //             fontSize: 18.sp,
            //             fontWeight: FontWeight.w400,
            //             color: Color(0xff858585),
            //           ),
            //         ),
            //       ),
            //       SizedBox(width: 8.w),
            //       Expanded(
            //         child: TextField(
            //           keyboardType: TextInputType.phone,
            //           decoration: InputDecoration(
            //             hintText: '',
            //             hintStyle: TextStyle(
            //               color: Color(0xffA4A4A4),
            //               fontSize: 20.sp,
            //               fontWeight: FontWeight.w400,
            //             ),
            //             border: InputBorder.none, // Removes default border
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            // SizedBox(
            //   height: 31.h,
            // ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Column(
            //       children: [
            //         Row(
            //           children: [
            //             SvgPicture.asset('assets/icons/relationship.svg'),
            //             SizedBox(
            //               width: 14.w,
            //             ),
            //             Column(
            //               crossAxisAlignment: CrossAxisAlignment.start,
            //               children: [
            //                 Text(
            //                   'Relationship',
            //                   style: TextStyle(
            //                     fontSize: 15,
            //                     fontWeight: FontWeight.w400,
            //                     color: Color(0xFF000000),
            //                   ),
            //                 ),
            //                 Text(
            //                   'Select one',
            //                   style: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                     color: Color(0xFF959595),
            //                   ),
            //                 ),
            //               ],
            //             )
            //           ],
            //         )
            //       ],
            //     ),
            //     Icon(
            //       Icons.arrow_forward_ios,
            //       color: Color(0xff000000),
            //       size: 16,
            //     )
            //   ],
            // ),

            // SizedBox(
            //   height: 70.h,
            // ),

            // Center(
            //   child: Text(
            //     textAlign: TextAlign.center,
            //     'We’ll send this contact an SMS inviting them to\ndownload the app, so then can monitor your \nsafety if you require help.',
            //     style: TextStyle(
            //       fontSize: 14,
            //       fontWeight: FontWeight.w400,
            //       color: const Color(0xFF8D8D8D),
            //     ),
            //   ),
            // ),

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
                        if (controller.name.text.isEmpty) {
                          Get.snackbar('Error', 'Please enter full name',
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              snackPosition: SnackPosition.BOTTOM);
                          return;
                        }

                        if (controller.phone.text.isEmpty) {
                          Get.snackbar('Error', 'Please enter phone number',
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              snackPosition: SnackPosition.BOTTOM);
                          return;
                        }

                        if (controller.email.text.isEmpty) {
                          Get.snackbar('Error', 'Please enter email',
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              snackPosition: SnackPosition.BOTTOM);
                          return;
                        }

                        controller.saveContact(
                            controller.email.text,
                            controller.name.text,
                            controller.phone.text,
                            selecetedRelationship);
                      },
                      // padding: EdgeInsets.symmetric(vertical: 10),
                      text: 'Add Contact',
                    );
            }),

            // PrimaryButton(
            //   fitWidth: true,
            //   onPressed: () {
            //     // Get.offNamed(TrustedContact.name);
            //   },
            //   // padding: EdgeInsets.symmetric(vertical: 10),
            //   text: 'Add contacts',
            // ),

            // SizedBox(
            //   height: 32,
            // ),

            // Center(
            //   child: GestureDetector(
            //     onTap: () {
            //       // Get.offNamed(AddContact.name);
            //     },
            //     child: Text(
            //       'Add from phone ontacts',
            //       style: TextStyle(
            //         fontSize: 15,
            //         fontWeight: FontWeight.w700,
            //         color: AppColors.primaryColor,
            //       ),
            //     ),
            //   ),
            // ),

            SizedBox(
              height: 32,
            ),
          ],
        ),
      )),
    );
  }
}
