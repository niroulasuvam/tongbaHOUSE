import 'package:flutter_test/flutter_test.dart';
import 'package:liquor_shop/features/onboarding/data/age_gate_storage.dart';
import 'package:liquor_shop/features/onboarding/presentation/pages/age_verification_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../support/test_helpers.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('AgeVerificationView asks the age question', (tester) async {
    await pumpApp(tester, const AgeVerificationView());

    expect(find.text('Are you 18 or older?'), findsOneWidget);
    expect(find.text("Yes, I'm 18 or older"), findsOneWidget);
    expect(find.text('No, I am under 18'), findsOneWidget);
  });

  testWidgets('AgeVerificationView blocks users under 18 and lets them go back', (tester) async {
    await pumpApp(tester, const AgeVerificationView());

    await tester.tap(find.text('No, I am under 18'));
    await tester.pumpAndSettle();
    expect(find.text("Sorry, you can't enter yet"), findsOneWidget);
    expect(await AgeGateStorage.isVerified(), isFalse);

    await tester.tap(find.text('Go back'));
    await tester.pumpAndSettle();
    expect(find.text('Are you 18 or older?'), findsOneWidget);
  });

  testWidgets('AgeVerificationView remembers the answer and opens onboarding', (tester) async {
    await pumpApp(tester, const AgeVerificationView());

    await tester.tap(find.text("Yes, I'm 18 or older"));
    await tester.pumpAndSettle();

    expect(await AgeGateStorage.isVerified(), isTrue);
    expect(find.text('Curated Collections'), findsOneWidget);
  });
}
