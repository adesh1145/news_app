// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'News App';

  @override
  String get topHeadlines => 'Top Headlines';

  @override
  String get latestNews => 'Latest News';

  @override
  String get categories => 'Categories';

  @override
  String get settings => 'Settings';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get notifications => 'Notifications';

  @override
  String get enableNotifications => 'Enable Notifications';

  @override
  String get searchNews => 'Search news...';

  @override
  String get readMore => 'Read More';

  @override
  String publishedAt(String time) {
    return 'Published $time';
  }

  @override
  String by(String author) {
    return 'By $author';
  }

  @override
  String get noArticles => 'No articles found';

  @override
  String get errorLoading => 'Error loading news';

  @override
  String get retry => 'Retry';

  @override
  String get all => 'All';

  @override
  String get business => 'Business';

  @override
  String get technology => 'Technology';

  @override
  String get sports => 'Sports';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get health => 'Health';

  @override
  String get science => 'Science';

  @override
  String get general => 'General';

  @override
  String get shareArticle => 'Share Article';

  @override
  String get openInBrowser => 'Open in Browser';

  @override
  String get theme => 'Theme';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get systemTheme => 'System';
}
