import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:noren_oauth_wrapper/noren_oauth_wrapper.dart';

import 'storage.dart';

GetIt locator = GetIt.instance;

Future<void> setupLocator() async {
  var data = await rootBundle.loadString(
    'assets/config/noren_oauth_config.json',
  );
  locator.registerLazySingleton(
    () => NorenOauthManager(
      config: jsonDecode(data),
      storage: FlutterTokenStorage(),
    ),
    instanceName: 'norenOAuthManager',
  );
}
