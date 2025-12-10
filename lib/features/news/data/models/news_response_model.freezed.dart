// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

NewsResponseModel _$NewsResponseModelFromJson(Map<String, dynamic> json) {
  return _NewsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$NewsResponseModel {
  String? get status => throw _privateConstructorUsedError;
  int? get totalResults => throw _privateConstructorUsedError;
  List<ArticleModel>? get articles => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this NewsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NewsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NewsResponseModelCopyWith<NewsResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsResponseModelCopyWith<$Res> {
  factory $NewsResponseModelCopyWith(
    NewsResponseModel value,
    $Res Function(NewsResponseModel) then,
  ) = _$NewsResponseModelCopyWithImpl<$Res, NewsResponseModel>;
  @useResult
  $Res call({
    String? status,
    int? totalResults,
    List<ArticleModel>? articles,
    String? code,
    String? message,
  });
}

/// @nodoc
class _$NewsResponseModelCopyWithImpl<$Res, $Val extends NewsResponseModel>
    implements $NewsResponseModelCopyWith<$Res> {
  _$NewsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NewsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? totalResults = freezed,
    Object? articles = freezed,
    Object? code = freezed,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalResults: freezed == totalResults
                ? _value.totalResults
                : totalResults // ignore: cast_nullable_to_non_nullable
                      as int?,
            articles: freezed == articles
                ? _value.articles
                : articles // ignore: cast_nullable_to_non_nullable
                      as List<ArticleModel>?,
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NewsResponseModelImplCopyWith<$Res>
    implements $NewsResponseModelCopyWith<$Res> {
  factory _$$NewsResponseModelImplCopyWith(
    _$NewsResponseModelImpl value,
    $Res Function(_$NewsResponseModelImpl) then,
  ) = __$$NewsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? status,
    int? totalResults,
    List<ArticleModel>? articles,
    String? code,
    String? message,
  });
}

/// @nodoc
class __$$NewsResponseModelImplCopyWithImpl<$Res>
    extends _$NewsResponseModelCopyWithImpl<$Res, _$NewsResponseModelImpl>
    implements _$$NewsResponseModelImplCopyWith<$Res> {
  __$$NewsResponseModelImplCopyWithImpl(
    _$NewsResponseModelImpl _value,
    $Res Function(_$NewsResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NewsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? totalResults = freezed,
    Object? articles = freezed,
    Object? code = freezed,
    Object? message = freezed,
  }) {
    return _then(
      _$NewsResponseModelImpl(
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalResults: freezed == totalResults
            ? _value.totalResults
            : totalResults // ignore: cast_nullable_to_non_nullable
                  as int?,
        articles: freezed == articles
            ? _value._articles
            : articles // ignore: cast_nullable_to_non_nullable
                  as List<ArticleModel>?,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NewsResponseModelImpl extends _NewsResponseModel {
  const _$NewsResponseModelImpl({
    this.status,
    this.totalResults,
    final List<ArticleModel>? articles,
    this.code,
    this.message,
  }) : _articles = articles,
       super._();

  factory _$NewsResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsResponseModelImplFromJson(json);

  @override
  final String? status;
  @override
  final int? totalResults;
  final List<ArticleModel>? _articles;
  @override
  List<ArticleModel>? get articles {
    final value = _articles;
    if (value == null) return null;
    if (_articles is EqualUnmodifiableListView) return _articles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? code;
  @override
  final String? message;

  @override
  String toString() {
    return 'NewsResponseModel(status: $status, totalResults: $totalResults, articles: $articles, code: $code, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsResponseModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalResults, totalResults) ||
                other.totalResults == totalResults) &&
            const DeepCollectionEquality().equals(other._articles, _articles) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    totalResults,
    const DeepCollectionEquality().hash(_articles),
    code,
    message,
  );

  /// Create a copy of NewsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsResponseModelImplCopyWith<_$NewsResponseModelImpl> get copyWith =>
      __$$NewsResponseModelImplCopyWithImpl<_$NewsResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsResponseModelImplToJson(this);
  }
}

abstract class _NewsResponseModel extends NewsResponseModel {
  const factory _NewsResponseModel({
    final String? status,
    final int? totalResults,
    final List<ArticleModel>? articles,
    final String? code,
    final String? message,
  }) = _$NewsResponseModelImpl;
  const _NewsResponseModel._() : super._();

  factory _NewsResponseModel.fromJson(Map<String, dynamic> json) =
      _$NewsResponseModelImpl.fromJson;

  @override
  String? get status;
  @override
  int? get totalResults;
  @override
  List<ArticleModel>? get articles;
  @override
  String? get code;
  @override
  String? get message;

  /// Create a copy of NewsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NewsResponseModelImplCopyWith<_$NewsResponseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
