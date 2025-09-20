import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tps/providers/base_provider.dart';
import 'package:tps/utils/event.dart';
import 'package:tps/utils/ui_state.dart';

abstract class BaseController<Provider extends BaseProvider>
    extends GetxController {
  late final Rx<UiState> state = Rx(initState());
  late final Provider provider = initProvider();

  void Function(AppEvent event)? eventHandler;

  UiState initState();
  Provider initProvider();
  void updateState(UiState state) {
    this.state.value = state;
  }

  void handleEvent(AppEvent event);

  void fireEvent(AppEvent event) {
    if (eventHandler != null) {
      eventHandler!(event);
    }
  }

  Future<T?> getPref<T>(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.get(key) as T?;
  }

  Future<void> setPref<T>(String key, T value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is String) {
      prefs.setString(key, value);
    } else if (value is bool) {
      prefs.setBool(key, value);
    } else if (value is double) {
      prefs.setDouble(key, value);
    } else if (value is int) {
      prefs.setInt(key, value);
    } else {
      debugPrint('T doesn\'t match any serializable type!');
    }
  }

  Future<void> removePref(String key) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }

  // Future<void> setUser(Map<dynamic, dynamic> user) async {
  //   final value = jsonEncode(user);
  //   final prefs = await SharedPreferences.getInstance();
  //   prefs.setString(PrefKeys.user, value);
  // }

  // Future<UserInfo?> getUser() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   if (prefs.containsKey(PrefKeys.user)) {
  //     return UserInfo.fromJson(jsonDecode(prefs.getString(PrefKeys.user)!));
  //   }

  //   return null;
  // }

  // Future<String?> getToken() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   if (prefs.containsKey(PrefKeys.token)) {
  //     return prefs.getString(PrefKeys.token);
  //   }

  //   return null;
  // }

  void moveToLoadingState(
      {String appBarTitle = 'Loading',
      String title = 'Fetching data, Please wait...',
      String subtitle = ''}) {
    updateState(LoadingUiState(
        appBarTitle: appBarTitle, title: title, subtitle: subtitle));
  }

  void moveToNormalState() {
    updateState(NormalUiState());
  }
}
