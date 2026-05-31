import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:test01_month05/features/base/data/data_source/api/base_remote_data_source.dart';
import 'package:test01_month05/features/base/data/entities/base_article_entity.dart';


class BaseRemoteDataSourceImpl implements BaseRemoteDataSource {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com/'));

  @override
  Future<List<BaseArticleEntity>> getBase() async {
    final Response response = await _dio.get('users');
    final listResponse = response.data['users'];

    List<BaseArticleEntity> baseList = [];
    listResponse.forEach((action){
      baseList.add(BaseArticleEntity.fromJson(action));
    });
    return baseList;
  }
}