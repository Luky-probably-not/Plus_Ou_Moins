import 'package:freezed_annotation/freezed_annotation.dart';

part 'Product.freezed.dart';
part 'Product.g.dart';

@freezed
abstract class Product with _$Product {
  const factory Product({
    required int id,
    @JsonKey(name: 'title') required String name,
    required double price,
    required String thumbnail,
    @Default(false) bool isVisible
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json)
    => _$ProductFromJson(json);
}