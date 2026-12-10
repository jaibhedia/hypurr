import 'package:web_socket_channel/web_socket_channel.dart';

class WebsocketService {
  WebSocketChannel connect() {
    return WebSocketChannel.connect(Uri.parse("wss://api.hyperliquid.xyz/ws"));
  }
}
