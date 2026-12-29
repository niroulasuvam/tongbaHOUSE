import 'package:flutter_test/flutter_test.dart';
import 'package:liquor_shop/features/splash/presentation/pages/splash_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../support/test_helpers.dart';

void main() {
  testWidgets('SplashView opens the age check on first launch', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await pumpApp(tester, const SplashView());

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Are you 18 or older?'), findsOneWidget);
  });

  testWidgets('SplashView skips the age check once confirmed', (tester) async {
    SharedPreferences.setMockInitialValues({'age_verified': true});
    await pumpApp(tester, const SplashView());

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Curated Collections'), findsOneWidget);
  });

  testWidgets('SplashView renders the title, tagline and age notice', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await pumpApp(tester, const SplashView());

    expect(find.text('TONGBA HOUSE'), findsOneWidget);
    expect(find.text('ELEVATE YOUR SPIRITS'), findsOneWidget);
    expect(find.text('Please drink responsibly · 18+ only'), findsOneWidget);

    // SplashView starts a 3s Timer that navigates onward; flush it so it
    // doesn't remain pending when the test tears down.
    await tester.pump(const Duration(seconds: 3));
  });
}
