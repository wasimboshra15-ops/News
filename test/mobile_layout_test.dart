import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:news/core/theme/app_theme.dart';
import 'package:news/data/news_repository.dart';
import 'package:news/screens/article/article_screen.dart';
import 'package:news/screens/home/home_screen.dart';
import 'package:news/screens/search/search_screen.dart';

void main() {
  void usePhoneViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> pumpScreen(WidgetTester tester, Widget screen) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        debugShowCheckedModeBanner: false,
        home: screen,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('home lays out on a phone viewport', (tester) async {
    usePhoneViewport(tester);
    await pumpScreen(tester, const HomeScreen());

    expect(find.text('Good Morning'), findsOneWidget);
    expect(find.text('Top stories'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.scrollUntilVisible(
      find.text('Latest stories'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Latest stories'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('search and article lay out on a phone', (tester) async {
    usePhoneViewport(tester);

    await pumpScreen(tester, const SearchScreen());
    expect(find.text('TRENDING NOW'), findsOneWidget);
    expect(tester.takeException(), isNull);

    final article = NewsRepository.instance.featured.first;
    await pumpScreen(tester, ArticleScreen(article: article));
    expect(find.text(article.title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
