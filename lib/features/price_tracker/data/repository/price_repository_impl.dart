import 'package:fpdart/fpdart.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/data/data_sources/remote_data_source.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/domain/repository/price_repository.dart';

class PriceRepositoryImpl implements PriceRepository {
  final RemoteDataSource _remoteDataSource;

  PriceRepositoryImpl(this._remoteDataSource);

  @override
  Either<Failure, Stream<PriceFeedEvent>> subscribeToStream() {
    try {
      var result = _remoteDataSource.connectToStream();
      return right(result);
    } catch (e) {
      return left(ServerFailure("Unable to connect to websocket: $e"));
    }
  }
}
