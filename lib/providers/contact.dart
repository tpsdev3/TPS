import 'package:get/get.dart';
import 'package:tps/providers/base_provider.dart';

class ContactProvider extends BaseProvider {
  Future<Response> getContact() async {
    return get(
      '/trusted-contacts',
    );
  }

  Future<Response> saveContact(
      String email, fullname, phoneNumber, relationship) async {
    return post(
      '/trusted-contacts/add',
      {
        'email': email,
        'fullname': fullname,
        'phoneNumber': phoneNumber,
        'relationship': relationship,
      },
    );
  }

  Future<Response> updateContact(
      String id, email, fullname, phoneNumber, relationship) async {
    return post(
      '/trusted-contacts/trusted-contacts/$id',
      {
        'email': email,
        'fullname': fullname,
        'phoneNumber': phoneNumber,
        'relationship': relationship,
      },
    );
  }

  Future<Response> deleteContact(String id) async {
    return post(
      '/trusted-contacts/delete',
      {
        'ids': [id],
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
