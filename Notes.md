# Architecture notes

`lib/main.dart` initializes the GetIt registrations and provides a `PriceBloc` to the home screen. The feature injects its repository, including in the widget test where an in-memory repository replaces the live feed.

The data source sends an `allMids` subscription over the public WebSocket and filters out other messages like the subscription acknowledgment. `AllMidsModel` parses payloads into a map of asset symbols and mid-price strings, wrapped in `PriceFeedEvent` (`PriceFeedSnapshot` or `PriceFeedReconnecting`). The repository exposes `Either<Failure, Stream<PriceFeedEvent>>` to the use case. The BLoC folds the result and emits UI states for the price screen, preserving the last known prices as stale while reconnecting after an initial snapshot. Events and states are sealed classes.

RxDart creates a fresh WebSocket for each subscription attempt. The data source samples prices once per second. Connection errors, a server close, or a five-second gap in price messages trigger retries with exponential backoff capped at one minute. A delivered price snapshot resets the backoff counter. Each connection is closed when the attempt ends or the subscription is cancelled.

The shared HTTP service is a scaffold. The active price screen uses the WebSocket service directly through the repository and use case.
