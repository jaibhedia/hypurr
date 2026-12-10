part of 'price_bloc.dart';

sealed class PriceEvent {}

final class SubscribeToPriceStream extends PriceEvent {}

final class UnsubscribeToPriceStream extends PriceEvent {}
