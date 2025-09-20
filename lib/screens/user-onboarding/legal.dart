import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tps/components/primary_button.dart';
import 'package:tps/screens/signup/Signup.dart';
import 'package:tps/utils/colors.dart';

class LegalInformationScreen extends StatefulWidget {
  const LegalInformationScreen({Key? key}) : super(key: key);

  static String name = '/legal';

  @override
  State<LegalInformationScreen> createState() => _LegalInformationScreenState();
}

class _LegalInformationScreenState extends State<LegalInformationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          "Legal Information",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.offNamed(SignUp.name),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Tab Bar
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                labelColor: Color(0xFF4D61FC),
                unselectedLabelColor: Color(0xff848484),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
                indicatorColor: Color(0xFF4A53FF),
                indicatorWeight: 2.5,
                tabs: const [
                  Tab(text: "Terms of use"),
                  Tab(text: "Privacy Policy"),
                ],
              ),
            ),

            // Tab content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _termsContent(),
                  _privacyContent(),
                ],
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.translate(
                  offset: Offset(0, 0),
                  child: Checkbox(
                    value: isChecked,
                    activeColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5)),
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                          color: Colors.black, fontSize: 12, height: 1.5),
                      children: [
                        TextSpan(
                            text:
                                "I have read and agree to the Terms of Use and Privacy Policy"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    isChecked == true
                        ? PrimaryButton(
                            fitWidth: true,
                            onPressed: () {
                              Get.offNamed(SignUp.name);
                            },
                            // padding: EdgeInsets.symmetric(vertical: 10),
                            text: 'Continue',
                          )
                        : Container(
                            width: double.infinity,
                            height: 53,
                            child: FilledButton(
                              onPressed: () {
                                // Get.offNamed(PreviewDetails.name);
                              },
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xffD9DAE1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                // padding: padding,
                              ),
                              child: Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff9CA4AE),
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ),

            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _termsContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "TERMS OF USE",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Last Updated: April 1, 2025",
            style: TextStyle(color: Color(0xffB3B9BF)),
          ),
          SizedBox(height: 16),
          Text(
            "Welcome to Third Party Security! By using our app, you agree to the following terms and conditions. Please read them carefully before proceeding.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "1. Acceptance of Terms",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "By accessing or using SecureGuard (\"the App\"), you acknowledge that you have read, understood, and agreed to be bound by these Terms of Use. If you do not agree, please do not use the App.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "2. Eligibility",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "You must be at least 18 years old to use this App. By using the App, you confirm that you meet this requirement.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "3. User Responsibilities",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "• You are responsible for the accuracy of the information you provide.\n• You agree not to use the App for any unlawful or prohibited activities.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "4. Emergency Features Disclaimer",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "While SecureGuard provides security and emergency alert features, it does not guarantee immediate assistance from authorities or emergency responders. Always follow standard safety measures in case of an emergency.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "5. Account Security",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "You are responsible for maintaining the confidentiality of your account credentials. If you suspect unauthorized access to your account, notify us immediately.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "6. Limitation of Liability",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "Third party security is provided \"as is\" without warranties of any kind. We are not liable for any damages arising from your use of the App, including but not limited to data loss, service interruptions, or unauthorized access.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "7. Changes to Terms",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "We reserve the right to modify these terms at any time. Your continued use of the App after changes are made constitutes your acceptance of the updated terms.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "8. Contact Information",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "For any questions about these Terms of Use, please contact us at support@thirdparty.com",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _privacyContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "PRIVACY POLICY",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Last Updated: April 1, 2025",
            style: TextStyle(color: Color(0xffB3B9BF)),
          ),
          SizedBox(height: 16),
          Text(
            "At Third Party Security, we value your privacy. This Privacy Policy explains how we collect, use, and protect your information when you use our App.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "1. Information We Collect",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "• Personal Information: Name, phone number, email address, emergency contacts, and other details you provide.\n"
            "• Location Data: With your permission, we collect real-time location data to enable security features.\n"
            "• Usage Data: We collect information about how you interact with the App, including features used and settings chosen.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "2. How We Use Your Information",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "• To provide security features and emergency alerts.\n"
            "• To improve the functionality and performance of the App.\n"
            "• To communicate with you regarding updates, security alerts, and customer support.\n"
            "• To comply with legal requirements.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "3. Data Sharing & Third Parties",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "We do not sell your personal data. However, we may share your information:\n"
            "• With emergency contacts or responders when an alert is triggered.\n"
            "• With third-party service providers that help us operate the App.\n"
            "• If required by law enforcement or legal authorities.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "4. Data Security",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "We use encryption and secure servers to protect your data. However, no system is completely secure, so we encourage you to use the App responsibly.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "5. Your Rights & Choices",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "• You can update or delete your personal information at any time.\n"
            "• You can disable location tracking in your device settings, though this may affect some features.\n"
            "• You may request a copy of your data by contacting us.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "6. Changes to This Policy",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "We may update this Privacy Policy periodically. Any changes will be posted within the App.",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            "7. Contact Information",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 8),
          Text(
            "For privacy-related inquiries, contact us at support@thirdpartysecurity.com",
            style: TextStyle(fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }
}
