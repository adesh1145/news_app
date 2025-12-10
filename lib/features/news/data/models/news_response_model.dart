import 'package:freezed_annotation/freezed_annotation.dart';
import 'article_model.dart';

part 'news_response_model.freezed.dart';
part 'news_response_model.g.dart';

/// Data model for NewsAPI response wrapper
@freezed
class NewsResponseModel with _$NewsResponseModel {
  const factory NewsResponseModel({
    String? status,
    int? totalResults,
    List<ArticleModel>? articles,
    String? code,
    String? message,
  }) = _NewsResponseModel;

  factory NewsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NewsResponseModelFromJson(json);

  const NewsResponseModel._();

  /// Check if response is successful
  bool get isSuccess => status == 'ok';

  /// Get error message if any
  String? get errorMessage => isSuccess ? null : (message ?? 'Unknown error');
}
