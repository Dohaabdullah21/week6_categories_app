import 'package:get/get.dart';

import '../../core/network/api_exception.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/category_repository.dart';
import '../../routes/app_routes.dart';

class CategoryController extends GetxController {
  CategoryController(this._repository, this._authRepository, this.userEmail);

  final CategoryRepository _repository;
  final AuthRepository _authRepository;
  final String? userEmail;
  final categories = <Category>[].obs;
  final initialLoading = true.obs;
  final refreshing = false.obs;
  final submitting = false.obs;
  final signingOut = false.obs;
  final verified = false.obs;
  final error = RxnString();
  final submissionError = RxnString();

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() => _load();
  Future<void> refreshCategories() => _load();

  Future<void> _load({bool afterMutation = false}) async {
    if (refreshing.value ||
        signingOut.value ||
        (submitting.value && !afterMutation)) {
      return;
    }
    refreshing.value = true;
    error.value = null;
    try {
      final result = await _repository.fetchCategories();
      if (!isClosed && !signingOut.value) {
        categories.assignAll(result);
        verified.value = true;
      }
    } catch (failure) {
      if (!isClosed && !signingOut.value) {
        error.value = ApiException.messageFor(failure);
      }
    } finally {
      if (!isClosed) {
        initialLoading.value = false;
        refreshing.value = false;
      }
    }
  }

  Future<bool> addCategory(String name) =>
      _mutate(() => _repository.addCategory(name.trim()));

  Future<bool> updateCategory(Category category, String name) =>
      _mutate(() => _repository.updateCategory(category, name.trim()));

  Future<bool> deleteCategory(int id) =>
      _mutate(() => _repository.deleteCategory(id));

  Future<bool> _mutate(Future<void> Function() action) async {
    if (!verified.value ||
        submitting.value ||
        refreshing.value ||
        signingOut.value) {
      return false;
    }
    submitting.value = true;
    submissionError.value = null;
    try {
      await action();
      // A failed reload must not invite a duplicate submission of a completed write.
      if (!isClosed) await _load(afterMutation: true);
      return !isClosed && !signingOut.value;
    } catch (failure) {
      if (!isClosed) submissionError.value = ApiException.messageFor(failure);
      return false;
    } finally {
      if (!isClosed) submitting.value = false;
    }
  }

  Future<void> logout() async {
    if (signingOut.value) return;
    signingOut.value = true;
    try {
      await _authRepository.logout();
      if (isClosed) return;
      categories.clear();
      verified.value = false;
      Get.closeAllSnackbars();
      Get.offAllNamed<void>(AppRoutes.login);
      Get.delete<CategoryController>();
    } catch (failure) {
      if (!isClosed) {
        signingOut.value = false;
        Get.snackbar('Sign-out failed', ApiException.messageFor(failure));
      }
    }
  }
}
