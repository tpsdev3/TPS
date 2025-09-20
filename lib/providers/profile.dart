import 'package:get/get.dart';
import 'package:tps/providers/base_provider.dart';

class ProfileProvider extends BaseProvider {
  Future<Response> getUser() async {
    return get(
      '/users/profile',
    );
  }

  Future<Response> setSOSPIN(String id, pin) async {
    return patch(
      '/users/$id/update-pin',
      {
        'pin': pin,
      },
    );
  }

  Future<Response> verifyPIN(String pin) async {
    return post(
      '/users/verify-pin',
      {
        'pin': pin,
      },
    );
  }
}
