import 'package:hypurr/core/di.dart';
import 'package:hypurr/features/price_tracker/data/data_sources/remote_data_source.dart';
import 'package:hypurr/features/price_tracker/data/repository/price_repository_impl.dart';
import 'package:hypurr/features/price_tracker/domain/repository/price_repository.dart';
import 'package:hypurr/features/price_tracker/domain/usecases/subscribe_to_stream.dart';
import 'package:hypurr/features/price_tracker/presentation/bloc/price_bloc.dart';

void initializePriceServices() {
  // Data Layer
  sl.registerLazySingleton<RemoteDataSource>(() => RemoteDataSource(sl()));
  sl.registerLazySingleton<PriceRepository>(() => PriceRepositoryImpl(sl()));

  // Domain Layer
  sl.registerLazySingleton<SubscribeToStream>(() => SubscribeToStream(sl()));

  // Presentation Layer
  sl.registerFactory<PriceBloc>(() => PriceBloc(sl()));
}
