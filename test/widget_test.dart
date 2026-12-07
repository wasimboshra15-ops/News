import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:news/app.dart';

void main() {
  testWidgets('home renders the edition and opens search', (tester) async {
    await tester.pumpWidget(const NewsApp());
    await tester.pumpAndSettle();

    expect(find.text('Good Morning'), findsOneWidget);
    expect(find.text('Here is some news for you.'), findsOneWidget);
    expect(find.text('Top stories'), findsOneWidget);

    await tester.tap(find.text('Search news, topics and people'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('TRENDING NOW'), findsOneWidget);
    expect(find.text('RECENT SEARCHES'), findsOneWidget);
  });

  testWidgets('view all opens search filtered to the category', (tester) async {
    await tester.pumpWidget(const NewsApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('VIEW ALL').first,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('VIEW ALL').first);
    await tester.pumpAndSettle();

    expect(find.text('3 results'), findsOneWidget);
    expect(
      find.text('A city rebuilds its waterfront, one public square at a time'),
      findsWidgets,
    );
  });

  testWidgets('searching returns matching stories', (tester) async {
    await tester.pumpWidget(const NewsApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Search news, topics and people'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Marathon');
    await tester.pumpAndSettle();

    expect(find.text('1 result'), findsOneWidget);
    expect(
      find.text('A marathon debut that rewrote the record books'),
      findsOneWidget,
    );
  });

  testWidgets('article preview sheet opens from a search result',
      (tester) async {
    await tester.pumpWidget(const NewsApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Search news, topics and people'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Marathon');
    await tester.pumpAndSettle();

    await tester.tap(find.text('A marathon debut that rewrote the record books'));
    await tester.pumpAndSettle();

    expect(find.text('Read full article'), findsOneWidget);
  });
}
