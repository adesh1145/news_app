/// API endpoint definitions for NewsAPI
class ApiEndpoints {
  ApiEndpoints._();

  /// Base URL for NewsAPI
  static const String baseUrl = 'https://newsapi.org/v2';

  /// Top headlines endpoint
  static const String topHeadlines = '/top-headlines';

  /// Everything (search) endpoint
  static const String everything = '/everything';

  /// Sources endpoint
  static const String sources = '/top-headlines/sources';
}

/// News categories supported by NewsAPI
enum NewsCategory {
  general,
  business,
  technology,
  sports,
  entertainment,
  health,
  science;

  String get value => name;

  String get displayName {
    switch (this) {
      case NewsCategory.general:
        return 'General';
      case NewsCategory.business:
        return 'Business';
      case NewsCategory.technology:
        return 'Technology';
      case NewsCategory.sports:
        return 'Sports';
      case NewsCategory.entertainment:
        return 'Entertainment';
      case NewsCategory.health:
        return 'Health';
      case NewsCategory.science:
        return 'Science';
    }
  }
}

/// Sort options for search results
enum NewsSortBy {
  /// Articles more closely related to query come first
  relevancy,

  /// Articles from popular sources come first
  popularity,

  /// Newest articles come first (default)
  publishedAt;

  String get value => name;

  String get displayName {
    switch (this) {
      case NewsSortBy.relevancy:
        return 'Relevancy';
      case NewsSortBy.popularity:
        return 'Popularity';
      case NewsSortBy.publishedAt:
        return 'Latest';
    }
  }
}

/// Supported languages for news search
enum NewsLanguage {
  en('English'),
  es('Español'),
  hi('हिंदी'),
  ar('العربية'),
  de('Deutsch'),
  fr('Français'),
  it('Italiano'),
  nl('Nederlands'),
  no('Norsk'),
  pt('Português'),
  ru('Русский'),
  sv('Svenska'),
  zh('中文');

  final String displayName;
  const NewsLanguage(this.displayName);

  String get code => name;
}

/// Supported countries for top headlines
enum NewsCountry {
  us('United States', '🇺🇸'),
  gb('United Kingdom', '🇬🇧'),
  in_('India', '🇮🇳'),
  au('Australia', '🇦🇺'),
  ca('Canada', '🇨🇦'),
  de('Germany', '🇩🇪'),
  fr('France', '🇫🇷'),
  jp('Japan', '🇯🇵'),
  ru('Russia', '🇷🇺'),
  cn('China', '🇨🇳');

  final String displayName;
  final String flag;
  const NewsCountry(this.displayName, this.flag);

  /// Get the API value (handle 'in_' -> 'in')
  String get code => name.replaceAll('_', '');
}

/// Search parameters for the /everything endpoint
class SearchParams {
  final String query;
  final String? searchIn; // title, description, content
  final String? sources;
  final String? domains;
  final String? excludeDomains;
  final DateTime? from;
  final DateTime? to;
  final NewsLanguage? language;
  final NewsSortBy sortBy;
  final int page;
  final int pageSize;

  const SearchParams({
    required this.query,
    this.searchIn,
    this.sources,
    this.domains,
    this.excludeDomains,
    this.from,
    this.to,
    this.language,
    this.sortBy = NewsSortBy.publishedAt,
    this.page = 1,
    this.pageSize = 20,
  });

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{
      'q': query,
      'page': page,
      'pageSize': pageSize,
      'sortBy': sortBy.value,
    };

    if (searchIn != null) params['searchIn'] = searchIn;
    if (sources != null) params['sources'] = sources;
    if (domains != null) params['domains'] = domains;
    if (excludeDomains != null) params['excludeDomains'] = excludeDomains;
    if (from != null) params['from'] = from!.toIso8601String().split('T')[0];
    if (to != null) params['to'] = to!.toIso8601String().split('T')[0];
    if (language != null) params['language'] = language!.code;

    return params;
  }

  SearchParams copyWith({
    String? query,
    String? searchIn,
    String? sources,
    String? domains,
    String? excludeDomains,
    DateTime? from,
    DateTime? to,
    NewsLanguage? language,
    NewsSortBy? sortBy,
    int? page,
    int? pageSize,
  }) {
    return SearchParams(
      query: query ?? this.query,
      searchIn: searchIn ?? this.searchIn,
      sources: sources ?? this.sources,
      domains: domains ?? this.domains,
      excludeDomains: excludeDomains ?? this.excludeDomains,
      from: from ?? this.from,
      to: to ?? this.to,
      language: language ?? this.language,
      sortBy: sortBy ?? this.sortBy,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}

/// Parameters for top headlines
class HeadlinesParams {
  final NewsCountry? country;
  final NewsCategory? category;
  final String? sources;
  final String? query;
  final int page;
  final int pageSize;

  const HeadlinesParams({
    this.country = NewsCountry.us,
    this.category,
    this.sources,
    this.query,
    this.page = 1,
    this.pageSize = 20,
  });

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{'page': page, 'pageSize': pageSize};

    // Can't mix sources with country/category
    if (sources != null) {
      params['sources'] = sources;
    } else {
      if (country != null) params['country'] = country!.code;
      if (category != null) params['category'] = category!.value;
    }

    if (query != null && query!.isNotEmpty) params['q'] = query;

    return params;
  }

  HeadlinesParams copyWith({
    NewsCountry? country,
    NewsCategory? category,
    String? sources,
    String? query,
    int? page,
    int? pageSize,
  }) {
    return HeadlinesParams(
      country: country ?? this.country,
      category: category ?? this.category,
      sources: sources ?? this.sources,
      query: query ?? this.query,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}
