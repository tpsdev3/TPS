import 'package:get/get.dart';
import 'package:tps/providers/base_provider.dart';

class MeetingProvider extends BaseProvider {
  Future<Response> getMeetings(String page, limit) async {
    return get(
      '/meetings?page=$page&limit=$limit',
    );
  }

  Future<Response> createMeeting(
      String email, fullname, phoneNumber, relationship) async {
    return post(
      '/meetings/create',
      {
        'email': email,
        'fullname': fullname,
        'phoneNumber': phoneNumber,
        'relationship': relationship,
      },
    );
  }

  Future<Response> viewMeeting(String id) async {
    return get(
      '/meetings/$id',
    );
  }

  Future<Response> updateMeeting(String id) async {
    return patch(
      '/meetings/$id',
      {},
    );
  }
}
