import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_client.dart';
import '../services/api_client_mock.dart';
import '../services/api_client_real.dart';
import '../repository/repository.dart';
import '../usecase/usecase.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupLocator({bool useMock = false}) async {
  await getIt.reset();

  final prefs = await SharedPreferences.getInstance();
  // Prefer the passed parameter and persist it (so UI toggle takes effect immediately).
  final effective = useMock;
  await prefs.setBool('useMock', effective);

  getIt.registerSingleton<SharedPreferences>(prefs);

  if (effective) {
    getIt.registerSingleton<ApiClient>(MockApiClient());
  } else {
    getIt.registerSingleton<ApiClient>(RealApiClient());
  }

  getIt.registerFactory<Repository>(() => Repository(getIt<ApiClient>()));
  getIt.registerFactory<UseCase>(() => UseCase(getIt<Repository>()));
}
