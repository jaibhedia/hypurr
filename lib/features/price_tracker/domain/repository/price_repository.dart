import 'package:fpdart/fpdart.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';

abstract interface class PriceRepository {
  Either<Failure, Stream<PriceFeedEvent>> subscribeToStream();
}
