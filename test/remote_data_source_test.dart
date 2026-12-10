import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hypurr/core/websocket.dart';
import 'package:hypurr/features/price_tracker/data/data_sources/remote_data_source.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

void main() {
  testWidgets('Reconnects after a clean close and closes on cancel', (
    tester,
  ) async {
    final first = _FakeChannel();
    final second = _FakeChannel();
    final service = _FakeWebsocketService([first, second]);
    final prices = <String?>[];
    final subscription = RemoteDataSource(service).connectToStream().listen(
      (snapshot) => prices.add(snapshot.priceFor('BTC')),
    );
    addTearDown(subscription.cancel);

    await tester.pump();
    expect(first.sink.messages, [contains('allMids')]);
    first.sendPrice('67000');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(prices, ['67000']);

    await first.incoming.close();
    await tester.pump();
    expect(first.sink.closed, isTrue);
    expect(second.sink.messages, isEmpty);

    await tester.pump(const Duration(seconds: 1));
    expect(second.sink.messages, [contains('allMids')]);
    second.sendPrice('67100');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(prices, ['67000', '67100']);

    await subscription.cancel();
    expect(second.sink.closed, isTrue);
    await second.incoming.close();
  });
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
  final messages = <Object?>[];
  var closed = false;

  @override
  void add(Object? data) => messages.add(data);

  @override
  Future<void> close([int? closeCode, String? closeReason]) async {
    closed = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
