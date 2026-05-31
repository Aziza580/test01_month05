import 'package:test01_month05/features/base/data/data_source/api/base_remote_data_source.dart';
import 'package:test01_month05/features/base/domain/models/base_article_model.dart';
import 'package:test01_month05/features/base/domain/repo/base_repository.dart';

class BaseRepositoryImpl implements BaseRepository {
  BaseRepositoryImpl({required this.baseRemoteDataSource});

  final BaseRemoteDataSource baseRemoteDataSource;

  @override
  Future<List<BaseArticleModel>> getBase() async {
    final result = await baseRemoteDataSource.getBase();
    return result.map((entity) => entity.transform()).toList();
  }
}