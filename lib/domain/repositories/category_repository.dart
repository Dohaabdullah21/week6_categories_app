import '../entities/category.dart';

abstract interface class CategoryRepository {
  Future<List<Category>> fetchCategories();
  Future<void> addCategory(String name);
  Future<void> updateCategory(Category category, String name);
  Future<void> deleteCategory(int id);
}
