import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get_it/get_it.dart';

import '../constant.dart';
import 'logging_interceptor.dart';

final locator = GetIt.instance;

/// Fungsi setup tunggal untuk DI
Future<void> setupLocator() async {
  final dio = await _createDio();

  // Register dependencies
  locator.registerLazySingleton<Dio>(() => dio);
  locator.registerLazySingleton<LoggingInterceptors>(
        () => LoggingInterceptors(dio: dio),
  );

  setupDependencies();
}

Future<Dio> _createDio() async {
  final options = BaseOptions(
    connectTimeout: const Duration(minutes: 1),
    receiveTimeout: const Duration(minutes: 1),
    baseUrl: Constant.BASE_URL,
  );

  final dio = Dio(options);

  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final client = HttpClient(context: SecurityContext(withTrustedRoots: false));
      client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
      return client;
    },
    validateCertificate: (certificate, host, port) => true,
  );

  dio.interceptors.add(LoggingInterceptors(dio: dio,));

  return dio;
}

Future<void> setupDependencies() async {
  // TODO: Daftarkan Service, Repository, UseCase, dan BLoC Anda di sini
}