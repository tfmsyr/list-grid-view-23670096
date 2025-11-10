import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_list_grid_app/main.dart';

void main() {
  testWidgets('HomePage menampilkan 3 tombol navigasi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Membuat ListView'), findsOneWidget);
    expect(find.text('Membuat Horizontal ListView'), findsOneWidget);
    expect(find.text('Membuat GridView'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsNWidgets(3));
  });

  testWidgets('Navigasi ke halaman ListViewPage berhasil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Membuat ListView'));
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('ListView Biasa'), findsOneWidget);
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('Navigasi ke halaman HorizontalListViewPage berhasil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Membuat Horizontal ListView'));
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('Horizontal ListView'), findsOneWidget);
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('Navigasi ke halaman GridViewPage berhasil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Membuat GridView'));
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('GridView'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });
}
