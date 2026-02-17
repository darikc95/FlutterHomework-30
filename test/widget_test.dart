import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_application_30/main.dart';
import 'package:flutter_application_30/di/service_locator.dart';
import 'package:flutter_application_30/usecase/usecase.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await setupLocator(useMock: true);
    final UseCase useCase = getIt<UseCase>();

    await tester.pumpWidget(MyApp(useCase: useCase));

    // Allow async data load
    await tester.pumpAndSettle();

    // Verify that initial data from mock is shown
    expect(find.text('mock data'), findsOneWidget);

    // Verify switch exists
    expect(find.byType(SwitchListTile), findsOneWidget);
  });
}
