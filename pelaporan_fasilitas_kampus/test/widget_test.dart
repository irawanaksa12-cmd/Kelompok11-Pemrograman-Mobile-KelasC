import 'package:flutter_test/flutter_test.dart';
import 'package:pelaporan_fasilitas_kampus/main.dart';

void main() {
  testWidgets('Splash menampilkan nama aplikasi dan tombol mulai', (tester) async {
    await tester.pumpWidget(const PelaporanFasilitasApp());
    expect(find.text('FASILITASKAMPUS'), findsOneWidget);
    expect(find.text('Mulai'), findsOneWidget);
  });
}
