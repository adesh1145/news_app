import '../../domain/entities/article_entity.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_datasource.dart';
import '../models/article_model.dart';
import '../../../../core/network/api_endpoints.dart';

/// Implementation of NewsRepository
class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource _remoteDataSource;

  NewsRepositoryImpl({required NewsRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  @override
  Future<List<ArticleEntity>> getTopHeadlines(HeadlinesParams params) async {
    final response = await _remoteDataSource.getTopHeadlines(params);

    if (!response.isSuccess) {
      throw Exception(response.errorMessage ?? 'Failed to fetch headlines');
    }

    return _mapArticles(response.articles ?? [], params.category?.value);
  }

  @override
  Future<List<ArticleEntity>> searchNews(SearchParams params) async {
    final response = await _remoteDataSource.searchNews(params);

    if (!response.isSuccess) {
      throw Exception(response.errorMessage ?? 'Failed to search news');
    }

    return _mapArticles(response.articles ?? [], null);
  }

  /// Map ArticleModel list to ArticleEntity list
  List<ArticleEntity> _mapArticles(
    List<ArticleModel> models,
    String? category,
  ) {
    return models
        .where(
          (article) => article.title != null && article.title != '[Removed]',
        )
        .map((model) => _mapToEntity(model, category))
        .toList();
  }

  /// Map single ArticleModel to ArticleEntity
  ArticleEntity _mapToEntity(ArticleModel model, String? category) {
    return ArticleEntity(
      id: _generateId(model),
      title: model.title ?? 'No Title',
      description: model.description,
      content: model.content,
      author: model.author,
      sourceName: model.source?.name ?? 'Unknown Source',
      sourceId: model.source?.id,
      url: model.url,
      imageUrl: model.urlToImage,
      publishedAt: _parseDate(model.publishedAt),
      category: category ?? 'general',
    );
  }

  /// Generate unique ID from article properties
  String _generateId(ArticleModel model) {
    final source = model.source?.id ?? model.source?.name ?? '';
    final title = model.title ?? '';
    final date = model.publishedAt ?? '';
    return '${source}_${title}_$date'.hashCode.toString();
  }

  /// Parse date string to DateTime
  DateTime _parseDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return DateTime.now();
    }
    try {
      return DateTime.parse(dateString);
    } catch (_) {
      return DateTime.now();
    }
  }
}
