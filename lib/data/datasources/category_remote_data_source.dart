import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/network/api_exception.dart';
import '../../domain/entities/category.dart';
import '../models/category_model.dart';

class CategoryRemoteDataSource {
  CategoryRemoteDataSource(this._dio);

  final Dio _dio;
  static const _path = ApiConstants.categories;
  Options get _protected =>
      Options(extra: {ApiConstants.protectedRequest: true});

  Future<List<Category>> fetchCategories() async {
    final response = await _dio.get<Object?>(_path, options: _protected);
    final data = response.data;
    if (data is! List) throw ApiException.invalidResponse;
    return data.map(CategoryModel.fromJson).toList();
  }

  Future<void> addCategory(String name) async {
    await _dio.post<void>(
      _path,
      data: CategoryModel.toJson(name),
      options: _protected,
    );
  }

  Future<void> updateCategory(Category category, String name) async {
    await _dio.put<void>(
      '$_path/${category.id}',
      data: CategoryModel.toJson(name, category),
      options: _protected,
    );
  }

  Future<void> deleteCategory(int id) async {
    await _dio.delete<void>('$_path/$id', options: _protected);
  }
}
