import '../entities/article_entity.dart';
import '../../../../core/network/api_endpoints.dart';

/// Abstract repository interface for news operations
abstract class NewsRepository {
  /// Fetch top headlines
  Future<List<ArticleEntity>> getTopHeadlines(HeadlinesParams params);

  /// Search news articles with advanced options
  Future<List<ArticleEntity>> searchNews(SearchParams params);
}
