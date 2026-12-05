import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'core/storage/token_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'presentation/bindings/initial_binding.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

class CategoriesApp extends StatelessWidget {
  const CategoriesApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    title: 'Categories Manager',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    initialBinding: InitialBinding(),
    initialRoute: Get.find<TokenStorageService>().hasSession
        ? AppRoutes.categories
        : AppRoutes.login,
    getPages: AppPages.pages,
  );
}
