import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:tugas7/main.dart';
import 'package:tugas7/cart_model.dart';

void main() {
  testWidgets('menambah produk ke keranjang menampilkan badge', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartModel(),
        child: const ShopApp(),
      ),
    );

    expect(find.text('Toko Elektronik'), findsOneWidget);

    await tester.tap(find.byTooltip('Tambah ke keranjang').first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
