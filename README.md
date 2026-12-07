# News

A dark, editorial-style news app built with Flutter from the supplied Figma
design. The reading experience is the focus: a draggable article preview sheet,
a distraction-free full-screen article, and a complete search flow.

## Screens

| Screen | What it does |
| --- | --- |
| **Home** | Greeting, edition date, search entry point, featured story carousel, category rails and the latest stories list. |
| **Search** | Autofocused field, live results, category filters (General, Business, Sports), recent searches, trending topics and empty states. |
| **Article preview** | A draggable modal bottom sheet with cover image, summary, byline, bookmark/share actions and a "Read full article" call to action. |
| **Full article** | Immersive hero image, reading progress bar, pull quote, tags, related stories and save/share controls. |

## Highlights

- Offline-first: a curated set of 7 sample stories, bundled images and fonts; no
  network or API keys required.
- Custom design system built on Material 3: warm monochrome palette, Manrope for
  UI text and Playfair Display for headlines.
- Responsive layouts checked at phone size (390 × 844) and tablet/desktop widths.
- Working bookmark state shared across the preview sheet and the article screen.
- Clipboard sharing, recent-search history and searchable tags/authors.

## Project structure

```
lib/
  app.dart                 App shell, theme and system UI styling
  main.dart                Entry point
  core/theme/              Colors and typography
  data/news_repository.dart  Sample newsroom content and saved/search state
  models/                  Article and category models
  screens/
    home/                  Home feed
    search/                Search and discovery
    article/               Bottom sheet preview + full-screen article
  widgets/                 Reusable cards, tiles, badges and empty states
assets/
  fonts/                   Manrope + Playfair Display (static TTFs)
  images/                  Bundled cover photography
```

## Getting started

```bash
flutter pub get
flutter run
```

Run on Chrome or Windows if no mobile emulator is available:

```bash
flutter run -d chrome
flutter run -d windows
```

## Quality checks

```bash
flutter analyze
flutter test
```

The test suite covers the home/search flow, the article bottom sheet, and phone
viewport layouts for each screen.

## Demo

A short screen recording of the app running: search, the article preview sheet, and the full article view.

[Watch the demo](news_demo.mp4)
