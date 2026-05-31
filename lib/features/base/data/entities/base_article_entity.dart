import 'package:test01_month05/features/base/domain/models/base_article_model.dart';

class BaseArticleEntity {
  const BaseArticleEntity({
    this.id,
    this.name,
    this.username,
    this.email,
    this.street,
    this.suite,
    this.city,
    this.zipcode,
    this.lat,
    this.lng,
  });

  final String? id;
  final String? name;
  final String? username;
  final String? email;
  final String? street;
  final String? suite;
  final String? city;
  final String? zipcode;
  final String? lat;
  final String? lng;

  factory BaseArticleEntity.fromJson(Map<String, dynamic> json) {
    return BaseArticleEntity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      street: json['street'] as String?,
      suite: json['suite'] as String?,
      city: json['city'] as String?,
      zipcode: json['zipcode'] as String?,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
    );
  }

  static List<BaseArticleEntity> fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null || jsonList.isEmpty) return [];

    return jsonList
        .map((e) => BaseArticleEntity.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  BaseArticleModel transform() {
    return BaseArticleModel(
      id: id ?? '',
      name: name ?? '',
      username: username ?? '',
      email: email ?? '',
      street: street ?? '',
      suite: suite ?? '',
      city: city ?? '',
      zipcode: zipcode ?? '',
      lat: lat ?? '',
      lng: lng ?? '',
    );
  }
}
