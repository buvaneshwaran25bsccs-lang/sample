import 'package:flutter_test/flutter_test.dart';
import 'package:dinodig/main.dart';

void main() {
  testWidgets('DinoDig app loads home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const DinoDigApp());

    expect(find.text('DinoDig'), findsOneWidget);
    expect(find.text('Dig Sites'), findsOneWidget);
    expect(find.text('Start Digging!'), findsOneWidget);
  });
}
