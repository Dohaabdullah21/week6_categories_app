import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../core/network/dio_client.dart';
import '../../core/storage/token_storage_service.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/datasources/category_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/category_repository.dart';
import '../../routes/app_routes.dart';
import '../controllers/category_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final storage = Get.find<TokenStorageService>();
    final refresh = AuthRemoteDataSource(DioClient.createTransport());
    final client = Get.put(
      DioClient(
        storage,
        refresh: refresh.refresh,
        onExpired: () {
          Get.closeAllSnackbars();
          Get.offAllNamed<void>(AppRoutes.login);
          Get.delete<CategoryController>();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (Get.currentRoute == AppRoutes.login) {
              Get.snackbar('Session expired', 'Please sign in again.');
            }
          });
        },
      ),
      permanent: true,
    );
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(AuthRemoteDataSource(client.dio), storage),
      fenix: true,
    );
    Get.lazyPut<CategoryRepository>(
      () => CategoryRepositoryImpl(CategoryRemoteDataSource(client.dio)),
      fenix: true,
    );
  }
}
