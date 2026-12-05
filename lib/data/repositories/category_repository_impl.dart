import 'package:dio/dio.dart';

import '../../core/network/api_error_handler.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_data_source.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl(this._remote);

  final CategoryRemoteDataSource _remote;

  Future<T> _send<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on DioException catch (error) {
      throw ApiErrorHandler.map(error);
    }
  }

  @override
  Future<List<Category>> fetchCategories() => _send(_remote.fetchCategories);

  @override
  Future<void> addCategory(String name) =>
      _send(() => _remote.addCategory(name));

  @override
  Future<void> updateCategory(Category category, String name) =>
      _send(() => _remote.updateCategory(category, name));

  @override
  Future<void> deleteCategory(int id) =>
      _send(() => _remote.deleteCategory(id));
}
