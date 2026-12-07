import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'screens/home/home_screen.dart';

/// Allows click-and-drag scrolling with a mouse on desktop and web.
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => const {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.invertedStylus,
      };
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  /// Keeps the mobile reading layout comfortable on desktop and web.
  static const double _maxContentWidth = 480;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      scrollBehavior: const _AppScrollBehavior(),
      home: const HomeScreen(),
      builder: (context, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
            systemNavigationBarColor: AppColors.background,
            systemNavigationBarIconBrightness: Brightness.light,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final content = child ?? const SizedBox.shrink();
              if (constraints.maxWidth <= _maxContentWidth) {
                return ColoredBox(
                  color: AppColors.background,
                  child: content,
                );
              }

              return ColoredBox(
                color: AppColors.background,
                child: Center(
                  child: SizedBox(
                    width: _maxContentWidth,
                    height: constraints.maxHeight,
                    child: MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        size: Size(
                          _maxContentWidth,
                          constraints.maxHeight,
                        ),
                      ),
                      child: content,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
