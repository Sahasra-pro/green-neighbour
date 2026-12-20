import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sus_project/pages/search_page.dart';

void main() {
  testWidgets('search result returns to the selected app section', (
    tester,
  ) async {
    int? selectedTab;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SearchPage(
                      onNavigate: (tab) => selectedTab = tab,
                    ),
                  ),
                );
              },
              child: const Text('Open search'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open search'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Impact dashboard'));
    await tester.pumpAndSettle();

    expect(selectedTab, 3);
    expect(find.text('Open search'), findsOneWidget);
  });
}
