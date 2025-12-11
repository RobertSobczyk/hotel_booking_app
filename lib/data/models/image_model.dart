import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_model.freezed.dart';
part 'image_model.g.dart';

/// Image model from API
@freezed
abstract class ImageModel with _$ImageModel {
  const factory ImageModel({
    required String large,
    required String small,
  }) = _ImageModel;

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
}
