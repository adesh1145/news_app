import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_entity.freezed.dart';

/// Domain entity representing a news article
@freezed
class ArticleEntity with _$ArticleEntity {
  const factory ArticleEntity({
    required String id,
    required String title,
    String? description,
    String? content,
    String? author,
    required String sourceName,
    String? sourceId,
    String? url,
    String? imageUrl,
    required DateTime publishedAt,
    @Default('general') String category,
  }) = _ArticleEntity;

  const ArticleEntity._();

  /// Get formatted time ago string
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(publishedAt);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  /// Check if article has an image
  bool get hasImage => imageUrl != null && imageUrl!.isNotEmpty;

  /// Get a short description (truncated if needed)
  String get shortDescription {
    if (description == null || description!.isEmpty) {
      return 'No description available';
    }
    if (description!.length <= 150) {
      return description!;
    }
    return '${description!.substring(0, 150)}...';
  }
}
