import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_application_30/di/service_locator.dart';
import 'package:flutter_application_30/usecase/usecase.dart';

void main() {
  test('UseCase returns mock data when mock ApiClient registered', () async {
    SharedPreferences.setMockInitialValues({});

    await setupLocator(useMock: true);

    final UseCase useCase = getIt<UseCase>();

    final result = await useCase.execute();

    expect(result, 'mock data');

    await getIt.reset();
  });
}
