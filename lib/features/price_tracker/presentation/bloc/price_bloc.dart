import 'dart:developer';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/domain/usecases/subscribe_to_stream.dart';

part 'price_events.dart';
part 'price_states.dart';

final class PriceBloc extends Bloc<PriceEvent, PriceState> {
  final SubscribeToStream _subscribeToPriceStream;
  // final UnsubscribeToStream _unsubscribeToPriceStream = UnsubscribeToStream();

  PriceBloc(this._subscribeToPriceStream) : super(InitialPriceState()) {
    on<SubscribeToPriceStream>(_onSubscribe, transformer: restartable());
    on<UnsubscribeToPriceStream>(_onUnsubscribe);
  }

  Future<void> _onSubscribe(
    SubscribeToPriceStream event,
    Emitter<PriceState> emit,
  ) async {
    emit(StartingPriceStreamState());

    final result = _subscribeToPriceStream.call(NoParams());

    await result.fold(
      (err) async {
        log("Error subscribing to stream: $err");
      },
      (stream) async {
        // Listen to the stream
        await emit.forEach<AllMids>(
          stream,
          onData: (data) {
            return PriceStreamActiveState(data);
          },
        );
      },
    );
  }

  Future<void> _onUnsubscribe(
    UnsubscribeToPriceStream event,
    Emitter<PriceState> emit,
  ) async {
    emit(StoppingPriceStreamState());

    emit(PriceStreamClosedState());
  }
}
