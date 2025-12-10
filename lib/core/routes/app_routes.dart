import 'package:get/get.dart';
import '../../features/news/presentation/views/news_view.dart';
import '../../features/news/presentation/views/article_detail_view.dart';
import '../../features/settings/presentation/views/settings_view.dart';

/// App route definitions
class AppRoutes {
  AppRoutes._();

  // Route names
  static const String home = '/';
  static const String news = '/news';
  static const String articleDetail = '/article-detail';
  static const String settings = '/settings';

  /// Get all app pages for GetMaterialApp
  static List<GetPage> get pages => [
    GetPage(name: home, page: () => const NewsView()),
    GetPage(name: news, page: () => const NewsView()),
    GetPage(name: articleDetail, page: () => const ArticleDetailView()),
    GetPage(name: settings, page: () => const SettingsView()),
  ];
}
