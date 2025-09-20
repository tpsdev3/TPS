import 'package:get/get.dart';
import 'package:tps/providers/base_provider.dart';

class AuthProvider extends BaseProvider {
  Future<Response> login(String email, password) async {
    return post(
      '/auth/login',
      {
        'email': email,
        'password': password,
      },
    );
  }

  Future<Response> requestOTP(String email, purpose) async {
    return post(
      '/otp/request',
      {
        'email': email,
        'purpose': purpose,
      },
    );
  }

  Future<Response> verifyOTP(String email, otp) async {
    return post(
      '/otp/verify',
      {
        'email': email,
        'purpose': 'email_verification',
        'otp': otp,
      },
    );
  }

  Future<Response> verifyOTP2(String email, otp) async {
    return post(
      '/otp/verify',
      {
        'email': email,
        'purpose': 'forgot_password',
        'otp': otp,
      },
    );
  }

  Future<Response> signUp(String email) async {
    return post(
      '/auth/signup',
      {'email': email},
    );
  }

  Future<Response> resendOTP(String email) async {
    return post(
      '/otp/request',
      {'email': email, 'purpose': 'email_verification'},
    );
  }

  Future<Response> signup(String email, otp, firstName, lastName, gender,
      password, ageGroup) async {
    return post(
      '/auth/onboard',
      {
        "email": email,
        "otp": otp,
        "firstName": firstName,
        "lastName": lastName,
        "gender": gender,
        "password": password,
        "ageGroup": ageGroup,
      },
    );
  }

  Future<Response> resetPassword(
    String password,
    confirmPassword,
    email,
    purpose,
    otp,
  ) async {
    return post(
      '/auth/reset-password',
      {
        "password": password,
        "confirmPassword": confirmPassword,
        "email": email,
        "purpose": purpose,
        "otp": otp,
      },
    );
  }
}
