import 'package:test01_month05/features/base/domain/models/base_article_model.dart';
import 'package:test01_month05/features/base/data/entities/base_article_entity.dart';

abstract class BaseRepository {
  Future<List<BaseArticleModel>> getBase();
}