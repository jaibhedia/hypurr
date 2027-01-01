part of 'price_bloc.dart';

sealed class PriceState {}

final class InitialPriceState extends PriceState {}

final class StartingPriceStreamState extends PriceState {}

final class StoppingPriceStreamState extends PriceState {}

final class PriceStreamActiveState extends PriceState {
  AllMids priceStreamData;

  PriceStreamActiveState(this.priceStreamData);
}

final class PriceStreamReconnectingState extends PriceState {
  final AllMids priceStreamData;

  PriceStreamReconnectingState(this.priceStreamData);
}

final class PriceStreamClosedState extends PriceState {}
