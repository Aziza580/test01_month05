import 'package:test01_month05/features/base/data/entities/base_article_entity.dart';

abstract class BaseRemoteDataSource {
  Future<List<BaseArticleEntity>> getBase();
}