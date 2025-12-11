import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating_info_model.freezed.dart';
part 'rating_info_model.g.dart';

/// Rating info model from API
@freezed
abstract class RatingInfoModel with _$RatingInfoModel {
  const factory RatingInfoModel({
    @JsonKey(name: 'reviews-count') required int reviewsCount,
    required double score,
    @JsonKey(name: 'score-description') required String scoreDescription,
  }) = _RatingInfoModel;

  factory RatingInfoModel.fromJson(Map<String, dynamic> json) =>
      _$RatingInfoModelFromJson(json);
}
