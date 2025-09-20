import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/controllers/contact.dart';
import 'package:tps/screens/contact/addContact.dart';
import 'package:tps/screens/contact/contactDetails.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/utils/colors.dart';

class EmergencyContact extends StatefulWidget {
  const EmergencyContact({super.key});

  static String name = '/emergency-contact';

  @override
  State<EmergencyContact> createState() => _EmergencyContactState();
}

class _EmergencyContactState extends State<EmergencyContact> {
  final controller = Get.put(ContactController());
  void showDetailsBottomSheet(BuildContext context, String id) {
    showModalBottomSheet(
      backgroundColor: AppColors.whiteColor,
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Contact Actions",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000)),
                      textAlign: TextAlign.left,
                    ),
                    InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Icon(
                          Icons.close,
                          color: Color(0xff707070),
                          size: 14,
                        ))
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    SvgPicture.asset('assets/icons/edit_contact.svg'),
                    SizedBox(width: 8),
                    Text(
                      "Edit contact",
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'ClashDisplay',
                          color: Color(0xff000000)),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    controller.deleteContact(id);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset('assets/icons/trash.svg'),
                      SizedBox(width: 8),
                      Text(
                        "Remove Contact",
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'ClashDisplay',
                            color: Color(0xffF91941)),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 70),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Emergency contact",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offAllNamed(Home.name),
        ),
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
            //     onTap: () => Get.offNamed(AddContact.name),
            //     child: SvgPicture.asset('assets/icons/back-arrow.svg')),
            // SizedBox(
            //   height: 37.h,
            // ),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: Color(0xffEEF4FF)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset('assets/icons/trusted.svg'),
                        SizedBox(
                          width: 5.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Trusted Guardians',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF2E3DB7),
                              ),
                            ),
                            Obx(
                              () => Text(
                                '${controller.contacts.length} verified contacts will be notified \nduring emergencies',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF2E3DB7),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),

                Obx(() {
                  if (controller.contacts.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  }

                  return Container(
                    child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.contacts.length,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (item, index) {
                          final cont = controller.contacts[index];

                          return Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                color: Color(0xffFFFFFF)),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              Get.offNamed(
                                                ContactDetails.name,
                                                arguments: cont,
                                              );
                                            },
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        CircleAvatar(
                                                          backgroundColor:
                                                              Color(0xffF2F4FF),
                                                          child: Text(
                                                            '${cont.fullname?[0].toUpperCase()}',
                                                            style: TextStyle(
                                                              fontSize: 19,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: Color(
                                                                  0xFF2030A9),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 14.w,
                                                        ),
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  '${cont.fullname}',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        15,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color: Color(
                                                                        0xFF000000),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  width: 4.w,
                                                                ),
                                                                SvgPicture
                                                                    .asset(
                                                                  'assets/icons/trusted.svg',
                                                                  width: 12,
                                                                )
                                                              ],
                                                            ),
                                                            Text(
                                                              '${cont.relationship}',
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Color(
                                                                    0xFF959595),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      InkWell(
                                          onTap: () => showDetailsBottomSheet(
                                              context, cont.id),
                                          child: SvgPicture.asset(
                                              'assets/icons/menu.svg')),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                          'assets/icons/trusted_phone.svg'),
                                      SizedBox(
                                        width: 4.w,
                                      ),
                                      Text(
                                        '${cont.phoneNumber}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF767C82),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                  );
                }),

                SizedBox(
                  height: 16.h,
                ),
                // Container(
                //   width: double.infinity,
                //   decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(7),
                //       color: Color(0xffFFFFFF)),
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 16.0, vertical: 20),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             Column(
                //               children: [
                //                 GestureDetector(
                //                   onTap: () {
                //                     Get.offNamed(ContactDetails.name);
                //                   },
                //                   child: Row(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     children: [
                //                       Column(
                //                         children: [
                //                           Row(
                //                             children: [
                //                               CircleAvatar(
                //                                 backgroundColor:
                //                                     Color(0xffF2F4FF),
                //                                 child: Text(
                //                                   'F',
                //                                   style: TextStyle(
                //                                     fontSize: 19,
                //                                     fontWeight: FontWeight.w500,
                //                                     color: Color(0xFF2030A9),
                //                                   ),
                //                                 ),
                //                               ),
                //                               SizedBox(
                //                                 width: 14.w,
                //                               ),
                //                               Column(
                //                                 crossAxisAlignment:
                //                                     CrossAxisAlignment.start,
                //                                 children: [
                //                                   Row(
                //                                     children: [
                //                                       Text(
                //                                         'Felonti Amosun',
                //                                         style: TextStyle(
                //                                           fontSize: 15,
                //                                           fontWeight:
                //                                               FontWeight.w500,
                //                                           color:
                //                                               Color(0xFF000000),
                //                                         ),
                //                                       ),
                //                                       SizedBox(
                //                                         width: 4.w,
                //                                       ),
                //                                       SvgPicture.asset(
                //                                         'assets/icons/trusted.svg',
                //                                         width: 12,
                //                                       )
                //                                     ],
                //                                   ),
                //                                   Text(
                //                                     'Friend or colleague',
                //                                     style: TextStyle(
                //                                       fontSize: 12,
                //                                       fontWeight:
                //                                           FontWeight.w400,
                //                                       color: Color(0xFF959595),
                //                                     ),
                //                                   ),
                //                                 ],
                //                               )
                //                             ],
                //                           )
                //                         ],
                //                       ),
                //                     ],
                //                   ),
                //                 ),
                //               ],
                //             ),
                //             InkWell(
                //                 onTap: () => showDetailsBottomSheet(context),
                //                 child:
                //                     SvgPicture.asset('assets/icons/menu.svg')),
                //           ],
                //         ),
                //         SizedBox(
                //           height: 10.h,
                //         ),
                //         Row(
                //           children: [
                //             SvgPicture.asset('assets/icons/trusted_phone.svg'),
                //             SizedBox(
                //               width: 4.w,
                //             ),
                //             Text(
                //               '+234 820 009 8476',
                //               style: TextStyle(
                //                 fontSize: 12,
                //                 fontWeight: FontWeight.w400,
                //                 color: Color(0xFF767C82),
                //               ),
                //             ),
                //           ],
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(
                //   height: 16.h,
                // ),
                // Container(
                //   width: double.infinity,
                //   decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(7),
                //       color: Color(0xffFFFFFF)),
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 16.0, vertical: 20),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             Column(
                //               children: [
                //                 GestureDetector(
                //                   onTap: () {
                //                     Get.offNamed(ContactDetails.name);
                //                   },
                //                   child: Row(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     children: [
                //                       Column(
                //                         children: [
                //                           Row(
                //                             children: [
                //                               CircleAvatar(
                //                                 backgroundColor:
                //                                     Color(0xffF2F4FF),
                //                                 child: Text(
                //                                   'F',
                //                                   style: TextStyle(
                //                                     fontSize: 19,
                //                                     fontWeight: FontWeight.w500,
                //                                     color: Color(0xFF2030A9),
                //                                   ),
                //                                 ),
                //                               ),
                //                               SizedBox(
                //                                 width: 14.w,
                //                               ),
                //                               Column(
                //                                 crossAxisAlignment:
                //                                     CrossAxisAlignment.start,
                //                                 children: [
                //                                   Row(
                //                                     children: [
                //                                       Text(
                //                                         'Felonti Amosun',
                //                                         style: TextStyle(
                //                                           fontSize: 15,
                //                                           fontWeight:
                //                                               FontWeight.w500,
                //                                           color:
                //                                               Color(0xFF000000),
                //                                         ),
                //                                       ),
                //                                       SizedBox(
                //                                         width: 4.w,
                //                                       ),
                //                                       SvgPicture.asset(
                //                                         'assets/icons/trusted.svg',
                //                                         width: 12,
                //                                       )
                //                                     ],
                //                                   ),
                //                                   Text(
                //                                     'Friend or colleague',
                //                                     style: TextStyle(
                //                                       fontSize: 12,
                //                                       fontWeight:
                //                                           FontWeight.w400,
                //                                       color: Color(0xFF959595),
                //                                     ),
                //                                   ),
                //                                 ],
                //                               )
                //                             ],
                //                           )
                //                         ],
                //                       ),
                //                     ],
                //                   ),
                //                 ),
                //               ],
                //             ),
                //             InkWell(
                //                 onTap: () => showDetailsBottomSheet(context),
                //                 child:
                //                     SvgPicture.asset('assets/icons/menu.svg')),
                //           ],
                //         ),
                //         SizedBox(
                //           height: 10.h,
                //         ),
                //         Row(
                //           children: [
                //             SvgPicture.asset('assets/icons/trusted_phone.svg'),
                //             SizedBox(
                //               width: 4.w,
                //             ),
                //             Text(
                //               '+234 820 009 8476',
                //               style: TextStyle(
                //                 fontSize: 12,
                //                 fontWeight: FontWeight.w400,
                //                 color: Color(0xFF767C82),
                //               ),
                //             ),
                //           ],
                //         )
                //       ],
                //     ),
                //   ),
                // ),
              ],
            )),

            PrimaryButton(
              fitWidth: true,
              onPressed: () {
                Get.offNamed(AddContact.name);
              },
              // padding: EdgeInsets.symmetric(vertical: 10),
              text: 'Add Trusted Contact',
            ),

            SizedBox(
              height: 32,
            ),
          ],
        ),
      )),
    );
  }
}
