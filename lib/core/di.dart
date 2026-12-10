import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hypurr/core/dio.dart';
import 'package:hypurr/core/websocket.dart';
import 'package:hypurr/features/price_tracker/di.dart';

final sl = GetIt.instance;

void initializeServices() {
  // Core stuff
  sl.registerLazySingleton<DioService>(() => DioService("https://meow.com"));
  sl.registerLazySingleton<Dio>(() => sl<DioService>().setup());
  sl.registerLazySingleton<WebsocketService>(() => WebsocketService());

  // Initialize services of price feature
  initializePriceServices();
}
