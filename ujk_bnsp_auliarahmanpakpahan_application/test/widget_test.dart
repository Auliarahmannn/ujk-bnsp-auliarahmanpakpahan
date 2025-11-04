import 'package:flutter_test/flutter_test.dart';
import 'package:ujk_bnsp_auliarahmanpakpahan_application/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Jalankan aplikasi utama
    await tester.pumpWidget(const InfoWisataApp());
    expect(find.text('Pilih Kota'), findsOneWidget);
  });
}
