import 'package:flutter_test/flutter_test.dart';

import 'package:baitaptuan3/main.dart';

void main() {
  testWidgets('Profile screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Nguyễn Hữu Diệu Ly'), findsOneWidget);
    expect(find.text('Featured Projects'), findsOneWidget);
    // Line-height phải ~1.21 như Figma (Material mặc định 1.43 làm tràn Stats Card).
    expect(tester.getSize(find.text('148')).height, closeTo(24.2, 0.5));
  });
}
