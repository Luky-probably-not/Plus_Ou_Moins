// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: (json['id'] as num).toInt(),
  name: json['title'] as String,
  price: (json['price'] as num).toDouble(),
  thumbnail: json['thumbnail'] as String,
  isVisible: json['isVisible'] as bool? ?? false,
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.name,
  'price': instance.price,
  'thumbnail': instance.thumbnail,
  'isVisible': instance.isVisible,
};
