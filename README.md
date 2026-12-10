# Hypurr

Hypurr is an independent, read-only Flutter app that displays live mid prices from Hyperliquid’s public `allMids` WebSocket feed. It puts BTC and ETH first and shows the other displayed symbols alphabetically. The current list skips raw spot IDs such as `@1`.

Open the app and wait for the price list to load. There is no account, wallet connection, API key, or order entry. [Hyperliquid WebSocket documentation](https://hyperliquid.gitbook.io/hyperliquid-docs/for-developers/api/websocket/subscriptions)

## Run locally

Install Flutter with Dart 3.11.4 or newer. The CI workflow pins Flutter 3.41.9. For a quick preview, use Chrome. [Flutter SDK archive](https://docs.flutter.dev/install/archive)

```sh
flutter doctor
flutter pub get
flutter run -d chrome
```

See the [device testing guide](docs/testing.md) for Android and iPhone testing without simulators, including the GitHub Actions APK and a browser preview over Wi-Fi. The browser preview and live price list require an internet connection.

## Project layout

| Path | Responsibility |
| --- | --- |
| `lib/main.dart` | App startup, theme and price screen |
| `lib/core/` | Dependency registration and WebSocket client |
| `lib/features/price_tracker/data/` | Subscription, message parsing and retry logic |
| `lib/features/price_tracker/domain/` | Price entities, repository contract and use cases |
| `lib/features/price_tracker/presentation/` | Price BLoC, states and widgets |
| `test/` | Offline checks for the price screen and WebSocket recovery |

See [architecture notes](Notes.md) for dependency injection, stream handling and common failure points.

## Contributing

Use [GitHub Discussions](https://github.com/jaibhedia/hypurr/discussions) for setup and project questions. Browse the [KWoC starter issues](MAINTAINERS.md#starter-issues) and read the [contribution guide](CONTRIBUTING.md) before opening a pull request. See the [code of conduct](CODE_OF_CONDUCT.md) and [security reporting policy](SECURITY.md) for community and reporting guidelines.

## License

Hypurr is available under the [MIT License](LICENSE).
