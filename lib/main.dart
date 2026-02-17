import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'di/service_locator.dart';
import 'usecase/usecase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupLocator(useMock: kDebugMode);

  final useCase = getIt<UseCase>();

  runApp(MyApp(useCase: useCase));
}

class MyApp extends StatelessWidget {
  final UseCase useCase;

  const MyApp({super.key, required this.useCase});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Домашнее задание №30',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(useCase: useCase),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final UseCase useCase;
  const MyHomePage({super.key, required this.useCase});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _data = '...';
  bool _useMock = false;

  @override
  void initState() {
    super.initState();

    final prefs = getIt<SharedPreferences>();
    _useMock = prefs.getBool('useMock') ?? kDebugMode;

    widget.useCase.execute().then((value) {
      setState(() {
        _data = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Домашнее задание №30'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SwitchListTile(
              title: const Text('Режим: Mock (debug) / Real (release)'),
              value: _useMock,
              onChanged: (val) async {
                setState(() {
                  _useMock = val;
                });

                await setupLocator(useMock: _useMock);
                final newUseCase = getIt<UseCase>();
                final newData = await newUseCase.execute();
                setState(() {
                  _data = newData;
                });
              },
            ),
            const Text('Данные от сервиса:'),
            Text(_data, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
