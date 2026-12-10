import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hypurr/core/websocket.dart';
import 'package:hypurr/features/price_tracker/data/data_sources/remote_data_source.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

void main() {
  test(
    'Reconnects after a clean close and closes on cancel',
    () async {
      final first = _FakeChannel();
      final second = _FakeChannel();
      final service = _FakeWebsocketService([first, second]);
      final firstPrice = Completer<String?>();
      final recoveredPrice = Completer<String?>();
      final subscription = RemoteDataSource(service).connectToStream().listen((
        snapshot,
      ) {
        final received = firstPrice.isCompleted ? recoveredPrice : firstPrice;
        received.complete(snapshot.priceFor('BTC'));
      });
      addTearDown(subscription.cancel);

      expect(await first.sink.firstMessage.future, contains('allMids'));
      first.sendPrice('67000');
      expect(await firstPrice.future, '67000');

      await first.incoming.close();
      expect(await second.sink.firstMessage.future, contains('allMids'));
      expect(first.sink.closed, isTrue);
      second.sendPrice('67100');
      expect(await recoveredPrice.future, '67100');

      await subscription.cancel();
      expect(second.sink.closed, isTrue);
      await second.incoming.close();
    },
    timeout: const Timeout(Duration(seconds: 15)),
  );
}

class _FakeWebsocketService extends WebsocketService {
  _FakeWebsocketService(Iterable<WebSocketChannel> channels)
    : _channels = channels.iterator;

  final Iterator<WebSocketChannel> _channels;

  @override
  WebSocketChannel connect() {
    if (!_channels.moveNext()) throw StateError('Unexpected reconnection');
    return _channels.current;
  }
}

class _FakeChannel implements WebSocketChannel {
  final incoming = StreamController<String>.broadcast();

  @override
  final _FakeSocketSink sink = _FakeSocketSink();

  @override
  Future<void> get ready async {}

  @override
  Stream<String> get stream => incoming.stream;

  void sendPrice(String price) {
    incoming.add('{"channel":"allMids","data":{"mids":{"BTC":"$price"}}}');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSocketSink implements WebSocketSink {
  final firstMessage = Completer<Object?>();
  var closed = false;

  @override
  void add(Object? data) => firstMessage.complete(data);

  @override
  Future<void> close([int? closeCode, String? closeReason]) async {
    closed = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
