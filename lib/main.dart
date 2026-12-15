import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hypurr/core/app_initializer.dart';
import 'package:hypurr/core/di.dart';
import 'package:hypurr/features/price_tracker/presentation/bloc/price_bloc.dart';
import 'package:hypurr/features/price_tracker/presentation/widgets/price_list.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized() makes sure the Flutter engine and platform channels are ready before the app starts. It’s required when you perform async initialization or use plugins before runApp(), otherwise you can run into binding-related runtime errors.
  WidgetsFlutterBinding.ensureInitialized();

  initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hypurr',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.greenAccent,
          brightness: Brightness.dark,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => sl<PriceBloc>(),
        child: const MyHomePage(title: 'Hypurr'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    context.read<PriceBloc>().add(SubscribeToPriceStream());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary.withAlpha(26),
                Theme.of(context).colorScheme.surface,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: BlocBuilder<PriceBloc, PriceState>(
        builder: (context, state) {
          switch (state) {
            case InitialPriceState():
              return const Center(child: Text("Initializing..."));

            case StartingPriceStreamState():
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text("Connecting to Hyperliquid..."),
                  ],
                ),
              );

            case PriceStreamActiveState(:final priceStreamData):
              return PriceList(mids: priceStreamData);

            case PriceStreamReconnectingState(:final priceStreamData):
              return Column(
                children: [
                  const _ReconnectingBanner(),
                  Expanded(
                    child: PriceList(mids: priceStreamData, isStale: true),
                  ),
                ],
              );

            case PriceStreamClosedState():
              return const Center(child: Text("Stream Closed"));

            case StoppingPriceStreamState():
              return const Center(child: Text("Stopping..."));
          }
        },
      ),
    );
  }
}

class _ReconnectingBanner extends StatelessWidget {
  const _ReconnectingBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accentColor = theme.brightness == Brightness.dark
        ? Colors.amberAccent
        : Colors.amber.shade900;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.withAlpha(26),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withAlpha(77)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: accentColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Reconnecting to Hyperliquid... Showing last known prices',
              style: theme.textTheme.bodySmall?.copyWith(
                color: accentColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
