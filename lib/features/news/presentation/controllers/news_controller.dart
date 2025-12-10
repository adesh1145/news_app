import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/article_entity.dart';
import '../../domain/repositories/news_repository.dart';
import '../../../../core/network/api_endpoints.dart';

/// News controller managing news list state with GetX
class NewsController extends GetxController {
  final NewsRepository _repository;

  NewsController({required NewsRepository repository})
    : _repository = repository;

  // Observable states
  final RxList<ArticleEntity> articles = <ArticleEntity>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentPage = 1.obs;
  final RxBool hasMoreData = true.obs;

  // Headlines parameters
  final Rx<NewsCountry> selectedCountry = NewsCountry.us.obs;
  final Rx<NewsCategory?> selectedCategory = Rx<NewsCategory?>(null);

  // Search parameters
  final RxString searchQuery = ''.obs;
  final RxBool isSearchMode = false.obs;
  final Rx<NewsSortBy> sortBy = NewsSortBy.publishedAt.obs;
  final Rx<NewsLanguage?> searchLanguage = Rx<NewsLanguage?>(null);
  final Rx<DateTime?> fromDate = Rx<DateTime?>(null);
  final Rx<DateTime?> toDate = Rx<DateTime?>(null);

  // Categories list
  List<NewsCategory> get categories => NewsCategory.values;

  // Sort options
  List<NewsSortBy> get sortOptions => NewsSortBy.values;

  // Country options
  List<NewsCountry> get countries => NewsCountry.values;

  // Language options
  List<NewsLanguage> get languages => NewsLanguage.values;

  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  /// Fetch news articles (headlines or search)
  Future<void> fetchNews({bool refresh = false}) async {
    if (refresh) {
      currentPage.value = 1;
      hasMoreData.value = true;
    }

    if (isLoading.value || isLoadingMore.value) return;

    try {
      if (refresh || articles.isEmpty) {
        isLoading.value = true;
      } else {
        isLoadingMore.value = true;
      }
      hasError.value = false;
      errorMessage.value = '';

      List<ArticleEntity> newArticles;

      if (isSearchMode.value && searchQuery.value.isNotEmpty) {
        // Use /everything endpoint for search
        newArticles = await _repository.searchNews(
          SearchParams(
            query: searchQuery.value,
            page: currentPage.value,
            sortBy: sortBy.value,
            language: searchLanguage.value,
            from: fromDate.value,
            to: toDate.value,
          ),
        );
      } else {
        // Use /top-headlines endpoint
        newArticles = await _repository.getTopHeadlines(
          HeadlinesParams(
            country: selectedCountry.value,
            category: selectedCategory.value,
            page: currentPage.value,
          ),
        );
      }

      if (refresh || currentPage.value == 1) {
        articles.value = newArticles;
      } else {
        articles.addAll(newArticles);
      }

      hasMoreData.value = newArticles.length >= 20;
      currentPage.value++;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error fetching news: $e');
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  /// Refresh news list
  Future<void> refreshNews() async {
    await fetchNews(refresh: true);
  }

  /// Load more articles (pagination)
  Future<void> loadMore() async {
    if (!hasMoreData.value || isLoadingMore.value) return;
    await fetchNews();
  }

  /// Change country and fetch headlines
  void changeCountry(NewsCountry country) {
    if (selectedCountry.value == country) return;

    selectedCountry.value = country;
    isSearchMode.value = false;
    searchQuery.value = '';
    articles.clear();
    fetchNews(refresh: true);
  }

  /// Change category and fetch news
  void changeCategory(NewsCategory? category) {
    if (selectedCategory.value == category) return;

    selectedCategory.value = category;
    isSearchMode.value = false;
    searchQuery.value = '';
    articles.clear();
    fetchNews(refresh: true);
  }

  /// Search news with query
  void search(String query) {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    searchQuery.value = query;
    isSearchMode.value = true;
    articles.clear();
    fetchNews(refresh: true);
  }

  /// Update search filters
  void updateSearchFilters({
    NewsSortBy? newSortBy,
    NewsLanguage? language,
    DateTime? from,
    DateTime? to,
  }) {
    if (newSortBy != null) sortBy.value = newSortBy;
    if (language != null) searchLanguage.value = language;
    if (from != null) fromDate.value = from;
    if (to != null) toDate.value = to;

    if (isSearchMode.value && searchQuery.value.isNotEmpty) {
      articles.clear();
      fetchNews(refresh: true);
    }
  }

  /// Clear date filters
  void clearDateFilters() {
    fromDate.value = null;
    toDate.value = null;
    if (isSearchMode.value && searchQuery.value.isNotEmpty) {
      articles.clear();
      fetchNews(refresh: true);
    }
  }

  /// Clear search and return to headlines
  void clearSearch() {
    searchQuery.value = '';
    isSearchMode.value = false;
    searchLanguage.value = null;
    fromDate.value = null;
    toDate.value = null;
    sortBy.value = NewsSortBy.publishedAt;
    articles.clear();
    fetchNews(refresh: true);
  }

  /// Get article by ID
  ArticleEntity? getArticleById(String id) {
    try {
      return articles.firstWhere((article) => article.id == id);
    } catch (_) {
      return null;
    }
  }
}
