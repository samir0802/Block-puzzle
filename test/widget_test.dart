import 'package:block_puzzle_mania/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:block_puzzle_mania/core/di/injection_container.dart';

void main() {
  testWidgets('app launches', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    if (!sl.isRegistered<SharedPreferences>()) {
      await configureDependencies();
    }
    await tester.pumpWidget(const BlockPuzzleManiaApp());
    await tester.pumpAndSettle();
    expect(find.text('Block Puzzle Mania'), findsOneWidget);
  });
}
