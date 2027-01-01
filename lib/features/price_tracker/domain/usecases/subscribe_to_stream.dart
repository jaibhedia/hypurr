import 'package:fpdart/fpdart.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/domain/repository/price_repository.dart';

final class SubscribeToStream
    implements StreamUseCase<PriceFeedEvent, NoParams> {
  final PriceRepository _priceRepository;

  SubscribeToStream(this._priceRepository);

  @override
  Either<Failure, Stream<PriceFeedEvent>> call(NoParams params) {
    try {
      var stream = _priceRepository.subscribeToStream();

      return stream;
    } catch (e) {
      return left(ServerFailure("Failed to subscribe to stream $e"));
    }
  }
}
