# Contributing to Hypurr

## Find something to work on

Open a GitHub Issue for a bug or feature idea. Use [GitHub Discussions](https://github.com/jaibhedia/hypurr/discussions) for setup and general project questions. If you want to work on an existing issue, leave a comment with your approach and ask any questions there. Check the [starter issues and roadmap](MAINTAINERS.md#starter-issues) if you are new to Flutter or open source.

For a bug report, include the operating system or browser, Flutter version if relevant, steps to reproduce, and what you expected to see. Include redacted logs or a screenshot if they help. Use the [security reporting instructions](SECURITY.md) for sensitive reports.

## Send a pull request

1. Fork the repository or start a branch from `main` if you have write access.
2. Keep the change focused on the issue and update tests or docs when the behavior changes.
3. Format the Dart files you touched and run the checks below. See the [testing guide](docs/testing.md) for browser and device options.
4. Open a pull request against `main`. Link the issue, describe the change and how you verified it, and attach a screenshot for a visible UI change if you can.
5. Reply to review comments in the pull request. Ask for help if you are stuck or need to hand the issue back.

```sh
dart format path/to/changed_file.dart
flutter analyze
flutter test
```

You are responsible for understanding and testing the code you submit. Credit code or assets you reuse and make sure their terms allow contribution to this project. For KWoC, follow the organizers’ current rules for participation and submission credit. Keep conversations respectful and follow the [code of conduct](CODE_OF_CONDUCT.md).
