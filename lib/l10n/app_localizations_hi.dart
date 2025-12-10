// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'समाचार ऐप';

  @override
  String get topHeadlines => 'मुख्य समाचार';

  @override
  String get latestNews => 'ताज़ा खबर';

  @override
  String get categories => 'श्रेणियाँ';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get language => 'भाषा';

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get enableNotifications => 'सूचनाएं सक्षम करें';

  @override
  String get searchNews => 'समाचार खोजें...';

  @override
  String get readMore => 'और पढ़ें';

  @override
  String publishedAt(String time) {
    return '$time पर प्रकाशित';
  }

  @override
  String by(String author) {
    return '$author द्वारा';
  }

  @override
  String get noArticles => 'कोई लेख नहीं मिला';

  @override
  String get errorLoading => 'समाचार लोड करने में त्रुटि';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get all => 'सभी';

  @override
  String get business => 'व्यापार';

  @override
  String get technology => 'प्रौद्योगिकी';

  @override
  String get sports => 'खेल';

  @override
  String get entertainment => 'मनोरंजन';

  @override
  String get health => 'स्वास्थ्य';

  @override
  String get science => 'विज्ञान';

  @override
  String get general => 'सामान्य';

  @override
  String get shareArticle => 'लेख साझा करें';

  @override
  String get openInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get theme => 'थीम';

  @override
  String get lightTheme => 'लाइट';

  @override
  String get darkTheme => 'डार्क';

  @override
  String get systemTheme => 'सिस्टम';
}
