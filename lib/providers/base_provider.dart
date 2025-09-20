import 'dart:convert';

// import 'package:coastx_mobile/utils/pref_keys.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
// import '../api/tsb_api.dart';

abstract class BaseProvider {
  late final httpClient = http.Client();

  final storage = GetStorage();

  final apiUrl = dotenv.env['API_URL'];

  Future<Map<String, String>> getHeaders() async {
    String? token = storage.read('token');

    // final prefs = await SharedPreferences.getInstance();
    // final token = prefs.getString(PrefKeys.token);

    final map = {};

    if (token != null) {
      map['Authorization'] = 'Bearer $token';
    }

    return {'Content-Type': 'application/json', ...map};
  }

  Future<Response> get(String path, {dynamic body}) async {
    try {
      // final apiUrl = dotenv.env['API_URL'];
      final url = '$apiUrl$path';
      final headers = await getHeaders();

      final request = http.Request('GET', Uri.parse(url));
      if (body != null) {
        request.body = jsonEncode(body);
      }

      request.headers.addAll(headers);

      final response = await httpClient.send(request);

      final data = await response.stream.bytesToString();

      return Response(
        request: null,
        statusCode: response.statusCode,
        bodyBytes: null,
        bodyString: data,
        statusText: response.reasonPhrase,
        body: jsonDecode(data),
      );
    } catch (e) {
      final body = {'message': e.toString()};

      return Response(
        request: null,
        statusCode: 500,
        bodyBytes: null,
        bodyString: jsonEncode(body),
        statusText: 'Internal Server Error',
        body: body,
      );
    }
  }

  Future<Response> post(String path, dynamic body) async {
    try {
      final url = '$apiUrl$path';
      final headers = await getHeaders();

      final request = http.Request('POST', Uri.parse(url));
      if (body != null) {
        request.body = jsonEncode(body);
      }

      request.headers.addAll(headers);

      final response = await httpClient.send(request);

      final data = await response.stream.bytesToString();

      return Response(
        request: null,
        statusCode: response.statusCode,
        bodyBytes: null,
        bodyString: data,
        statusText: response.reasonPhrase,
        body: jsonDecode(data),
      );
    } catch (e) {
      final body = {'message': e.toString()};

      return Response(
        request: null,
        statusCode: 500,
        bodyBytes: null,
        bodyString: jsonEncode(body),
        statusText: 'Internal Server Error',
        body: body,
      );
    }
  }

  Future<Response> patch(String path, dynamic body) async {
    try {
      final url = '$apiUrl$path';
      final headers = await getHeaders();

      final request = http.Request('PATCH', Uri.parse(url));
      if (body != null) {
        request.body = jsonEncode(body);
      }

      request.headers.addAll(headers);

      final response = await httpClient.send(request);

      final data = await response.stream.bytesToString();

      return Response(
        request: null,
        statusCode: response.statusCode,
        bodyBytes: null,
        bodyString: data,
        statusText: response.reasonPhrase,
        body: jsonDecode(data),
      );
    } catch (e) {
      final body = {'message': e.toString()};

      return Response(
        request: null,
        statusCode: 500,
        bodyBytes: null,
        bodyString: jsonEncode(body),
        statusText: 'Internal Server Error',
        body: body,
      );
    }
  }

  Future<Response> delete(String path, dynamic body) async {
    try {
      final url = '$apiUrl$path';
      final headers = await getHeaders();

      final request = http.Request('DELETE', Uri.parse(url));
      if (body != null) {
        request.body = jsonEncode(body);
      }

      request.headers.addAll(headers);

      final response = await httpClient.send(request);

      final data = await response.stream.bytesToString();

      return Response(
        request: null,
        statusCode: response.statusCode,
        bodyBytes: null,
        bodyString: data,
        statusText: response.reasonPhrase,
        body: jsonDecode(data),
      );
    } catch (e) {
      final body = {'message': e.toString()};

      return Response(
        request: null,
        statusCode: 500,
        bodyBytes: null,
        bodyString: jsonEncode(body),
        statusText: 'Internal Server Error',
        body: body,
      );
    }
  }
}
