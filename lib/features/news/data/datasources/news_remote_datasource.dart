import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/news_response_model.dart';

/// Abstract interface for news remote data source
abstract class NewsRemoteDataSource {
  /// Fetch top headlines from NewsAPI
  Future<NewsResponseModel> getTopHeadlines(HeadlinesParams params);

  /// Search news articles using /everything endpoint
  Future<NewsResponseModel> searchNews(SearchParams params);
}

/// Implementation of NewsRemoteDataSource using Dio
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final ApiClient _apiClient;

  NewsRemoteDataSourceImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<NewsResponseModel> getTopHeadlines(HeadlinesParams params) async {
    final response = await _apiClient.get(
      ApiEndpoints.topHeadlines,
      queryParameters: params.toQueryParameters(),
    );

    return NewsResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<NewsResponseModel> searchNews(SearchParams params) async {
    final response = await _apiClient.get(
      ApiEndpoints.everything,
      queryParameters: params.toQueryParameters(),
    );

    return NewsResponseModel.fromJson(response.data as Map<String, dynamic>);
  }
}
