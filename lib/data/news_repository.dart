import 'package:flutter/foundation.dart';

import '../models/article.dart';
import '../models/news_category.dart';

/// Local, offline-first editorial content for the app.
///
/// The assignment focuses on the reading experience, so the newsroom ships
/// with a small, curated set of stories instead of depending on a live API.
class NewsRepository {
  NewsRepository._() {
    final now = DateTime.now();
    articles = [
      Article(
        id: 'bailed-out-german-expansion',
        title: 'Bailed-out German expansion stirs a new industrial debate',
        summary:
            'Berlin stepped in to save a flagship battery plant. Now the real '
            'argument is about what the rescue says about Europe\'s industrial '
            'policy — and who pays for the next one.',
        body: const [
          'The morning shift had barely started when the news came through: '
              'the plant would stay open. For the workers gathered outside the '
              'gates in Brandenburg, it was a reprieve. For everyone else in '
              'Berlin, it was the beginning of a much harder conversation.',
          'The rescue package is worth close to €9 billion, a mix of loan '
              'guarantees, equity and a promise of cheap power for the next '
              'decade. Supporters call it a strategic necessity. Critics call it '
              'a blank cheque written for an industry that has spent years '
              'warning about the cost of energy and then doing very little '
              'about it.',
          'What makes this case different is the timing. The plant sits at the '
              'centre of Europe\'s attempt to build a domestic battery supply '
              'chain, and its failure would have rippled through a dozen smaller '
              'suppliers. But the deal also sets a precedent: when the next '
              'factory wobbles, the political cost of saying no will be higher.',
          'Inside the works council office, there is relief but little '
              'euphoria. The agreement protects jobs for now, yet the shift to '
              'cheaper chemistry and imported cells continues. The question '
              'nobody wants to answer out loud is what happens when the '
              'subsidy runs out.',
        ],
        image: 'assets/images/business.jpg',
        category: NewsCategory.business,
        author: 'Maya Lindqvist',
        source: 'The Ledger',
        publishedAt: now.subtract(const Duration(minutes: 48)),
        readMinutes: 6,
        tags: ['Germany', 'Industry', 'Economy', 'Energy'],
        isFeatured: true,
      ),
      Article(
        id: 'waterfront-rebuild',
        title: 'A city rebuilds its waterfront, one public square at a time',
        summary:
            'After a decade of false starts, the old docks are becoming a '
            'neighbourhood again. The architects behind it explain why the '
            'best design decision was to build less.',
        body: const [
          'For years the waterfront was a place people drove past rather than '
              'through: a stretch of concrete, cranes and wire fencing that '
              'separated the city from its own river. The plans on the table '
              'were always enormous, and they always seemed to stall.',
          'The version that finally broke ground is smaller than almost anyone '
              'expected. Instead of a single master-planned district, the city '
              'carved the site into a handful of public squares, each designed '
              'with a different neighbourhood group in mind.',
          'The first square opened in spring and has already become the '
              'informal living room of the district: children on the stepped '
              'terraces, office workers eating lunch on the sea wall, a '
              'bookshop that spills onto the pavement on sunny days.',
          'Not everything has gone smoothly. Rents around the site have risen '
              'faster than the affordable-housing quota was able to keep up '
              'with, and the second phase has been delayed by a dispute over '
              'the ferry terminal. Still, the lesson is hard to miss: give '
              'people somewhere to sit, and a city starts to feel like one.',
        ],
        image: 'assets/images/world.jpg',
        category: NewsCategory.general,
        author: 'Daniel Okafor',
        source: 'Northline',
        publishedAt: now.subtract(const Duration(hours: 2, minutes: 10)),
        readMinutes: 5,
        tags: ['Cities', 'Design', 'Housing'],
        isFeatured: true,
      ),
      Article(
        id: 'ceasefire-diplomacy',
        title: 'The quiet diplomacy behind a fragile ceasefire',
        summary:
            'Away from the cameras, a handful of mid-level officials spent '
            'three weeks shuttling between capitals. This is how the deal '
            'came together — and why it may not hold.',
        body: const [
          'The announcement took four minutes. The work behind it took three '
              'weeks of meetings that almost nobody noticed, held in airport '
              'lounges and the back rooms of ministries that were not supposed '
              'to be talking to each other.',
          'The first breakthrough was procedural. Rather than trying to agree '
              'on a final settlement, the mediators asked both sides to agree '
              'on a single question: what would a pause look like on the ground? '
              'That narrowed the conversation enough to keep it alive.',
          'A second round of talks nearly collapsed over the sequencing of '
              'prisoner releases. It was rescued by a compromise that gave each '
              'side a public victory while postponing the hardest names for '
              'later — a technique that has worked before, and one that carries '
              'the seeds of its own failure.',
          'For now, the guns are quieter and aid convoys are moving. Diplomats '
              'involved in the talks are careful not to describe the deal as a '
              'turning point. "It is a pause," one of them said. "We should not '
              'pretend it is peace."',
        ],
        image: 'assets/images/politics.jpg',
        category: NewsCategory.general,
        author: 'Lina Haddad',
        source: 'Meridian',
        publishedAt: now.subtract(const Duration(hours: 4, minutes: 25)),
        readMinutes: 7,
        tags: ['Diplomacy', 'Peace', 'World'],
      ),
      Article(
        id: 'press-freedom-report',
        title: 'What the new press freedom report actually measures',
        summary:
            'The annual index is cited everywhere, but its methodology is '
            'surprisingly contested. We read the fine print so you don\'t have '
            'to.',
        body: const [
          'Every year the numbers arrive with the authority of a scoreboard, '
              'and every year the arguments about them follow the same script. '
              'The new press freedom index is out, and the headline is a '
              'familiar one: the global picture is getting worse.',
          'The index combines five indicators, from the safety of journalists '
              'to the legal framework in which they work. Each is weighted, and '
              'the weighting is where much of the criticism begins. A country '
              'with a single high-profile prosecution can fall sharply; a '
              'country with routine, low-level harassment can climb if its '
              'laws look good on paper.',
          'That does not make the report useless. It makes it a starting point. '
              'The most useful part is not the ranking but the case notes: the '
              'specific arrests, the licensing decisions, the ownership changes '
              'that rarely make the news outside the country concerned.',
          'Read alone, the ranking flattens very different problems into a '
              'single number. Read alongside the reporting, it becomes '
              'something closer to a map — imperfect, but useful if you know '
              'where the edges are.',
        ],
        image: 'assets/images/media.jpg',
        category: NewsCategory.general,
        author: 'Jonas Meyer',
        source: 'The Review',
        publishedAt: now.subtract(const Duration(hours: 7)),
        readMinutes: 4,
        tags: ['Media', 'Journalism', 'Analysis'],
      ),
      Article(
        id: 'central-banks-slow-path',
        title: 'Markets hold their breath as central banks signal a slower path',
        summary:
            'Investors had priced in three cuts this year. The latest minutes '
            'suggest they may get one. The repricing is already showing up in '
            'bond markets.',
        body: const [
          'The word that did the damage was "patient". Used twice in the latest '
              'set of minutes, it was enough to push rate expectations back by '
              'almost a full quarter and send the two-year yield to its highest '
              'level in three weeks.',
          'The logic inside the committee is not complicated. Growth has held '
              'up better than forecast, unemployment remains low, and services '
              'inflation is proving stickier than the headline numbers suggest. '
              'Cutting too early, several members argued, would risk having to '
              'reverse course later.',
          'Markets are less convinced. The forward curve still implies at '
              'least one cut before the end of the year, and equity investors '
              'appear to be betting that the committee will blink if the labour '
              'market softens.',
          'For households, the practical effect is a longer wait on mortgages '
              'and car loans. For companies carrying floating-rate debt, the '
              'difference between one cut and three is the difference between a '
              'manageable year and a difficult one.',
        ],
        image: 'assets/images/markets.jpg',
        category: NewsCategory.business,
        author: 'Priya Nair',
        source: 'The Ledger',
        publishedAt: now.subtract(const Duration(hours: 5, minutes: 15)),
        readMinutes: 5,
        tags: ['Markets', 'Inflation', 'Interest rates'],
      ),
      Article(
        id: 'marathon-record',
        title: 'A marathon debut that rewrote the record books',
        summary:
            'She had never raced the distance before. Twenty-six miles later, '
            'the record was gone and the training plan behind it became the '
            'story.',
        body: const [
          'The pace was ambitious from the gun, and for the first ten miles it '
              'looked like a mistake. By the halfway point it looked like a '
              'statement. By the finish line it was history.',
          'What made the run remarkable was not just the time but the build-up. '
              'Her coach had spent two years converting a middle-distance '
              'runner into a marathoner, extending her long runs by five minutes '
              'a week and refusing to chase fast times in the meantime.',
          'The final five kilometres were the fastest of the race. "I kept '
              'waiting for the wall," she said afterwards. "It never came. I '
              'think I was too tired to notice."',
          'The result changes the map for the season ahead. A string of '
              'established marathoners now have a new benchmark, and the '
              'autumn races suddenly look far more interesting.',
        ],
        image: 'assets/images/sports.jpg',
        category: NewsCategory.sports,
        author: 'Tomas Reyes',
        source: 'Full Time',
        publishedAt: now.subtract(const Duration(hours: 1, minutes: 35)),
        readMinutes: 3,
        tags: ['Athletics', 'Marathon', 'Records'],
        isFeatured: true,
      ),
      Article(
        id: 'transfer-window-economics',
        title: 'Inside the transfer window\'s new economics',
        summary:
            'The headline fees keep rising, but the smart money is moving '
            'elsewhere: sell-on clauses, performance bonuses and the quiet art '
            'of the structured deal.',
        body: const [
          'The number on the back page is almost never the number the club will '
              'actually pay. Behind every nine-figure transfer is a schedule of '
              'instalments, bonuses and clauses that can change the value of the '
              'deal by tens of millions.',
          'This summer, more than half of the largest moves in Europe included '
              'a meaningful sell-on percentage. For selling clubs, that is a '
              'bet on the future. For buyers, it is a way to lower the upfront '
              'cost without losing face.',
          'The other shift is positional. Clubs are paying premiums for '
              'versatility, players who can cover two or three roles in a '
              'compressed calendar. The traditional specialist is becoming a '
              'luxury item.',
          'None of this has made the market any less volatile. It has simply '
              'moved the risk around: from the balance sheet to the bonus '
              'clause, and from the transfer fee to the wage bill.',
        ],
        image: 'assets/images/sports.jpg',
        category: NewsCategory.sports,
        author: 'Amara Diallo',
        source: 'Full Time',
        publishedAt: now.subtract(const Duration(hours: 9)),
        readMinutes: 4,
        tags: ['Football', 'Transfers', 'Business'],
      ),
    ];
  }

  static final NewsRepository instance = NewsRepository._();

  late final List<Article> articles;

  final ValueNotifier<Set<String>> savedIds = ValueNotifier<Set<String>>({});

  final List<String> recentSearches = [
    'German expansion',
    'Marathon',
    'Ceasefire',
  ];

  final List<String> trendingTopics = const [
    'German expansion',
    'Ceasefire',
    'Marathon',
    'Waterfront',
  ];

  List<Article> get featured =>
      articles.where((article) => article.isFeatured).toList(growable: false);

  List<Article> latest({int limit = 6}) =>
      (List<Article>.of(articles)
            ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt)))
          .take(limit)
          .toList(growable: false);

  List<Article> byCategory(NewsCategory category) => articles
      .where((article) => article.category == category)
      .toList(growable: false);

  List<Article> search(String query, {NewsCategory? category}) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return const [];

    bool matches(Article article) =>
        article.title.toLowerCase().contains(normalized) ||
        article.summary.toLowerCase().contains(normalized) ||
        article.category.label.toLowerCase().contains(normalized) ||
        article.author.toLowerCase().contains(normalized) ||
        article.tags.any((tag) => tag.toLowerCase().contains(normalized));

    return articles
        .where(matches)
        .where((article) => category == null || article.category == category)
        .toList(growable: false);
  }

  void toggleSaved(String id) {
    final next = Set<String>.of(savedIds.value);
    if (!next.remove(id)) next.add(id);
    savedIds.value = next;
  }

  void addRecentSearch(String query) {
    final cleaned = query.trim();
    if (cleaned.isEmpty) return;
    recentSearches.removeWhere(
      (item) => item.toLowerCase() == cleaned.toLowerCase(),
    );
    recentSearches.insert(0, cleaned);
    if (recentSearches.length > 6) recentSearches.removeLast();
  }

  void removeRecentSearch(String query) => recentSearches.remove(query);
}
