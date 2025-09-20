import 'package:get/get.dart';
import 'package:tps/screens/contact/addContact.dart';
import 'package:tps/screens/contact/contactDetails.dart';
import 'package:tps/screens/contact/emptyContact.dart';
import 'package:tps/screens/contact/trustedContact.dart';
import 'package:tps/screens/forgot-password/otp.dart';
import 'package:tps/screens/forgot-password/password-success.dart';
import 'package:tps/screens/forgot-password/reset-password.dart';
import 'package:tps/screens/forgot-password/verifyEmail.dart';
import 'package:tps/screens/home/cancelJourney.dart';
import 'package:tps/screens/home/emergencyContact.dart';
import 'package:tps/screens/home/endJourney.dart';
import 'package:tps/screens/home/facebook.dart';
import 'package:tps/screens/home/home.dart';
import 'package:tps/screens/home/instagram.dart';
import 'package:tps/screens/home/meetingDetails.dart';
import 'package:tps/screens/home/meetingJourney.dart';
import 'package:tps/screens/home/previewDetails.dart';
import 'package:tps/screens/home/startJourney.dart';
import 'package:tps/screens/home/twitter.dart';
import 'package:tps/screens/login/login.dart';
import 'package:tps/screens/onboarding/OnboardingScreen.dart';
import 'package:tps/screens/signup/Signup.dart';
import 'package:tps/screens/signup/otp.dart';
import 'package:tps/screens/splash/SplashScreen.dart';
import 'package:tps/screens/user-onboarding/age.dart';
import 'package:tps/screens/user-onboarding/createPassword.dart';
import 'package:tps/screens/user-onboarding/gender.dart';
import 'package:tps/screens/user-onboarding/legal.dart';
import 'package:tps/screens/user-onboarding/name.dart';

final pages = <GetPage>[
  GetPage(
    name: SplashScreen.name,
    page: () => const SplashScreen(),
  ),
  GetPage(
    name: OnboardingScreen.name,
    page: () => const OnboardingScreen(),
  ),
  GetPage(
    name: SignUp.name,
    page: () => const SignUp(),
  ),
  GetPage(
    name: SignUpOTP.name,
    page: () => const SignUpOTP(),
  ),
  GetPage(
    name: Login.name,
    page: () => const Login(),
  ),
  GetPage(
    name: Name.name,
    page: () => const Name(),
  ),
  GetPage(
    name: Gender.name,
    page: () => const Gender(),
  ),
  GetPage(
    name: Age.name,
    page: () => const Age(),
  ),
  GetPage(
    name: CreatePassword.name,
    page: () => const CreatePassword(),
  ),
  GetPage(
    name: EmptyContact.name,
    page: () => const EmptyContact(),
  ),
  GetPage(
    name: AddContact.name,
    page: () => const AddContact(),
  ),
  GetPage(
    name: TrustedContact.name,
    page: () => const TrustedContact(),
  ),
  GetPage(
    name: ContactDetails.name,
    page: () => const ContactDetails(),
  ),
  GetPage(
    name: Home.name,
    page: () => const Home(),
  ),
  GetPage(
    name: Meetingdetails.name,
    page: () => const Meetingdetails(),
  ),
  GetPage(
    name: Instagram.name,
    page: () => const Instagram(),
  ),
  GetPage(
    name: Facebook.name,
    page: () => const Facebook(),
  ),
  GetPage(
    name: Twitter.name,
    page: () => const Twitter(),
  ),
  GetPage(
    name: PreviewDetails.name,
    page: () => const PreviewDetails(),
  ),
  GetPage(
    name: StartJourney.name,
    page: () => const StartJourney(),
  ),
  GetPage(
    name: Meetingjourney.name,
    page: () => const Meetingjourney(),
  ),
  GetPage(
    name: CancelJourney.name,
    page: () => const CancelJourney(),
  ),
  GetPage(
    name: EndJourney.name,
    page: () => const EndJourney(),
  ),
  GetPage(
    name: EmergencyContact.name,
    page: () => const EmergencyContact(),
  ),
  GetPage(
    name: VerifyEmail.name,
    page: () => const VerifyEmail(),
  ),
  GetPage(
    name: OTP.name,
    page: () => const OTP(),
  ),
  GetPage(
    name: ResetPassword.name,
    page: () => const ResetPassword(),
  ),
  GetPage(
    name: PasswordSuccess.name,
    page: () => const PasswordSuccess(),
  ),
  GetPage(
    name: LegalInformationScreen.name,
    page: () => const LegalInformationScreen(),
  ),
];
