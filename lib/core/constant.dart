// ignore_for_file: constant_identifier_names

import 'package:flutter/services.dart';

class Constant {
  static const APP_TITLE='Virtual Command Center';
  static const String APP_STATE_KEY = 'APP_STATE';
  static const String APP_TOKEN = 'token';
  static const String REFRESH_TOKEN = 'refresh_token';
  static const String RESPONSE_CSRF_TOKEN = 'csrf_token';
  static const String CSRF_TOKEN_LOGIN = 'csrf_token_login';
  static const String DATA_USER = 'data_user';
  static const String levelUser = 'level_user';
  static const String unitCode = 'unit_code';
  static const String deviceId = 'deviceId';
  static const String lastLogin = 'last_login';
  static const MethodChannel methodChannel = MethodChannel('custom_keyboard_channel');
  static const MethodChannel signatureMethodChannel = MethodChannel('signature_channel');

  //BASE URL PROD
  static const String BASE_URL = 'https://dummyjson.com/';

  static const String APP_STATE_ONBOARDING_KEY = "APP_STATE_ONBOARDING";
  static const String APP_STATE_USER_CREDENTIAL_KEY = 'APP_STATE_USER_CREDENTIAL';
  static const String APP_STATE_USER_DEVICE_TOKEN_KEY = 'APP_STATE_USER_DEVICE_TOKEN';

  static const appMaincolor = "#00A2B9";
}