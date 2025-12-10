import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

import '../../../../l10n/app_localizations.dart';
import '../controllers/news_controller.dart';
import '../widgets/article_card.dart';
import '../widgets/news_shimmer.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/theme/app_colors.dart';

/// Main news list view with inline search
class NewsView extends StatefulWidget {
  const NewsView({super.key});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  Timer? _debounceTimer;
  bool _isSearchExpanded = false;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query, NewsController controller) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (query.trim().isNotEmpty) {
        controller.search(query.trim());
      } else if (controller.isSearchMode.value) {
        controller.clearSearch();
      }
    });
  }

  void _toggleSearch(NewsController controller) {
    setState(() {
      _isSearchExpanded = !_isSearchExpanded;
    });

    if (_isSearchExpanded) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _searchFocusNode.requestFocus();
      });
    } else {
      _searchController.clear();
      controller.clearSearch();
      _searchFocusNode.unfocus();
    }
  }

  void _clearSearch(NewsController controller) {
    _searchController.clear();
    controller.clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NewsController>();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildAppBar(context, controller, theme, l10n),
          if (!_isSearchExpanded)
            _buildCountryAndCategoryTabs(context, controller, theme, l10n),
        ],
        body: _buildBody(context, controller, l10n),
      ),
    );
  }

  Widget _buildAppBar(
    BuildContext context,
    NewsController controller,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    return SliverAppBar(
      floating: true,
      pinned: true,
      expandedHeight: _isSearchExpanded ? 65 : 100,
      flexibleSpace: FlexibleSpaceBar(
        title: _isSearchExpanded
            ? _buildSearchField(context, controller, theme)
            : Obx(() {
                final isSearch = controller.isSearchMode.value;
                return Text(
                  isSearch ? 'Search Results' : l10n.appTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                );
              }),
        titlePadding: EdgeInsets.only(
          left: 16,
          right: _isSearchExpanded ? 50 : 0,
          bottom: _isSearchExpanded ? 12 : 16,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            _isSearchExpanded ? Icons.close_rounded : Icons.search_rounded,
          ),
          onPressed: () => _toggleSearch(controller),
        ),
        if (!_isSearchExpanded)
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => Get.toNamed(AppRoutes.settings),
          ),
      ],
    );
  }

  Widget _buildSearchField(
    BuildContext context,
    NewsController controller,
    ThemeData theme,
  ) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        onChanged: (value) => _onSearchChanged(value, controller),
        style: theme.textTheme.bodySmall,
        decoration: InputDecoration(
          hintText: 'Search news...',
          hintStyle: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8),
            child: Obx(
              () => controller.isLoading.value
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.search_rounded, size: 18),
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 36,
            minHeight: 36,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded, size: 16),
                  onPressed: () => _clearSearch(controller),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 8,
          ),
          isDense: true,
        ),
        textInputAction: TextInputAction.search,
        onSubmitted: (value) {
          if (value.trim().isNotEmpty) {
            controller.search(value.trim());
          }
        },
      ),
    );
  }

  Widget _buildCountryAndCategoryTabs(
    BuildContext context,
    NewsController controller,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Obx(() {
            final isSearch = controller.isSearchMode.value;
            if (isSearch) {
              return _buildSearchResultsHeader(context, controller, theme);
            }
            return _buildCountrySelector(context, controller, theme);
          }),
          const SizedBox(height: 8),
          Obx(() {
            final isSearch = controller.isSearchMode.value;
            if (isSearch) {
              return const SizedBox.shrink();
            }
            return _buildCategoryTabs(context, controller, theme, l10n);
          }),
        ],
      ),
    );
  }

  Widget _buildSearchResultsHeader(
    BuildContext context,
    NewsController controller,
    ThemeData theme,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Obx(() {
              final query = controller.searchQuery.value;
              final articleCount = controller.articles.length;
              return Chip(
                avatar: const Icon(Icons.search, size: 16),
                label: Text(
                  '"$query" ($articleCount)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall,
                ),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () {
                  _searchController.clear();
                  controller.clearSearch();
                  setState(() => _isSearchExpanded = false);
                },
                visualDensity: VisualDensity.compact,
              );
            }),
          ),
          const SizedBox(width: 8),
          Obx(() {
            final currentSort = controller.sortBy.value;
            return PopupMenuButton<NewsSortBy>(
              initialValue: currentSort,
              onSelected: (value) =>
                  controller.updateSearchFilters(newSortBy: value),
              child: Chip(
                avatar: const Icon(Icons.sort, size: 16),
                label: Text(
                  currentSort.displayName,
                  style: theme.textTheme.labelSmall,
                ),
                visualDensity: VisualDensity.compact,
              ),
              itemBuilder: (context) => controller.sortOptions.map((option) {
                return PopupMenuItem<NewsSortBy>(
                  value: option,
                  child: Text(option.displayName),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCountrySelector(
    BuildContext context,
    NewsController controller,
    ThemeData theme,
  ) {
    return Container(
      height: 40,
      margin: const EdgeInsets.only(top: 8),
      child: Obx(() {
        final selectedCountry = controller.selectedCountry.value;
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: controller.countries.length,
          itemBuilder: (context, index) {
            final country = controller.countries[index];
            final isSelected = selectedCountry == country;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text('${country.flag} ${country.displayName}'),
                selected: isSelected,
                onSelected: (_) => controller.changeCountry(country),
                selectedColor: theme.colorScheme.primary.withValues(alpha: 0.2),
                labelStyle: TextStyle(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 12,
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildCategoryTabs(
    BuildContext context,
    NewsController controller,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    return Container(
      height: 45,
      margin: const EdgeInsets.only(bottom: 8),
      child: Obx(() {
        final selectedCategory = controller.selectedCategory.value;
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: controller.categories.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              final isSelected = selectedCategory == null;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(l10n.all),
                  selected: isSelected,
                  onSelected: (_) => controller.changeCategory(null),
                  selectedColor: theme.colorScheme.primary.withValues(
                    alpha: 0.2,
                  ),
                  labelStyle: TextStyle(
                    color: isSelected ? theme.colorScheme.primary : null,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              );
            }

            final category = controller.categories[index - 1];
            final isSelected = selectedCategory == category;
            final color =
                AppColors.categoryColors[category.value] ??
                theme.colorScheme.primary;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text(_getCategoryLabel(category, l10n)),
                selected: isSelected,
                onSelected: (_) => controller.changeCategory(category),
                selectedColor: color.withValues(alpha: 0.2),
                labelStyle: TextStyle(
                  color: isSelected ? color : null,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                side: isSelected ? BorderSide(color: color) : null,
              ),
            );
          },
        );
      }),
    );
  }

  String _getCategoryLabel(NewsCategory category, AppLocalizations l10n) {
    switch (category) {
      case NewsCategory.general:
        return l10n.general;
      case NewsCategory.business:
        return l10n.business;
      case NewsCategory.technology:
        return l10n.technology;
      case NewsCategory.sports:
        return l10n.sports;
      case NewsCategory.entertainment:
        return l10n.entertainment;
      case NewsCategory.health:
        return l10n.health;
      case NewsCategory.science:
        return l10n.science;
    }
  }

  Widget _buildBody(
    BuildContext context,
    NewsController controller,
    AppLocalizations l10n,
  ) {
    return Obx(() {
      final isLoading = controller.isLoading.value;
      final hasError = controller.hasError.value;
      final articles = controller.articles;
      final hasMoreData = controller.hasMoreData.value;

      if (isLoading && articles.isEmpty) {
        return const NewsShimmer();
      }

      if (hasError && articles.isEmpty) {
        return _buildErrorWidget(context, controller, l10n);
      }

      if (articles.isEmpty) {
        return _buildEmptyWidget(context, l10n);
      }

      return RefreshIndicator(
        onRefresh: controller.refreshNews,
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 20),
          itemCount: articles.length + 1,
          itemBuilder: (context, index) {
            if (index == articles.length) {
              if (hasMoreData) {
                controller.loadMore();
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              return const SizedBox.shrink();
            }

            final article = articles[index];
            return ArticleCard(
              article: article,
              isCompact: index > 2,
              onTap: () =>
                  Get.toNamed(AppRoutes.articleDetail, arguments: article),
            );
          },
        ),
      );
    });
  }

  Widget _buildErrorWidget(
    BuildContext context,
    NewsController controller,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.errorLoading,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Obx(
              () => Text(
                controller.errorMessage.value,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: controller.refreshNews,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.newspaper_rounded,
              size: 64,
              color: theme.colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noArticles,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
