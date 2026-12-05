# قائمة مطابقة واجب الأسبوع السادس

يشير «اختبار آلي» إلى فحص محلي ببيانات اختبار. راجع [تقرير الاختبارات](TEST_REPORT.md) لنتائج الأوامر، و[عقد API](API_CONTRACT.md) لحالات HTTP المرصودة.

| رقم | المتطلب | التنفيذ | التحقق |
| --- | --- | --- | --- |
| 1 | مشروع Android باسم `week6_categories_app` وعرض باسم Categories Manager وواجهة إنجليزية ووثائق عربية | `pubspec.yaml`، `lib/app.dart`، `android/app/src/main/AndroidManifest.xml`، `README.md` | إعداد المشروع والواجهة |
| 2 | Swagger وOpenAPI وHTTP/HTTPS وعقد التسجيل والدخول والتجديد وCRUD وProblemDetails | `API_CONTRACT.md`، `lib/core/constants/api_constants.dart` | تحقق مباشر من Swagger وJSON و401 و400. العمليات بحساب قيد التحقق |
| 3 | Dart null safety وDio وGet وGetStorage وflutter_test وflutter_lints | `pubspec.yaml`، `pubspec.lock` | حل الاعتماديات على Flutter 3.50.2 وDart 3.14.2 |
| 4 | Clean Architecture وفصل الكيانات وواجهات المستودعات عن الشبكة والتخزين والواجهة | `lib/domain/`، `lib/data/`، `lib/core/`، `lib/presentation/` | تحليل التطبيق واختبارات المستودعات والنماذج والواجهة |
| 5 | تهيئة GetStorage وحفظ وقراءة وتدوير ومسح التوكِنات والبريد دون كلمة المرور | `lib/main.dart`، `lib/core/storage/token_storage_service.dart` | اختبار حفظ البيانات في الملف ومسحها، وبدء التطبيق بجلسة محفوظة |
| 6 | Dio مركزي، BaseOptions، عنوان قابل للتغيير، مهلات، JSON وسجل تطوير آمن | `lib/core/network/dio_client.dart`، `lib/core/constants/api_constants.dart` | إعداد المصدر واختبارات Dio المحلية |
| 7 | Bearer للمضيف الصحيح، 401، تجديد مشترك، إعادة واحدة، منع الحلقات، حفظ الجلسة عند الأعطال المؤقتة | `lib/core/network/auth_interceptor.dart`، `lib/presentation/bindings/initial_binding.dart` | اختبارات حقن Bearer والطلبات المتزامنة والرفض والتوقف بعد إعادة واحدة |
| 8 | أخطاء الشبكة والمهلات والإلغاء و400/401/403/404/409/422/429/5xx وProblemDetails والتحقق | `lib/core/network/api_error_handler.dart`، `lib/core/network/api_exception.dart` | اختبار محلي و400 مباشر من API |
| 9 | تسجيل ودخول وخروج وتحقق الحقول وتأكيد كلمة المرور وإخفاؤها ومنع التكرار | `lib/presentation/widgets/auth_form.dart`، `custom_text_field.dart`، `lib/presentation/controllers/auth_controller.dart`، `category_controller.dart`، `lib/data/repositories/auth_repository_impl.dart` | اختبارات النماذج والتنقل والخروج. المصادقة الحية قيد التحقق |
| 10 | GetMaterialApp، GetPage، ثلاثة مسارات، Bindings، AuthGuardMiddleware، استعادة جلسة يتحقق منها الخادم | `lib/app.dart`، `lib/routes/`، `lib/core/middleware/auth_guard_middleware.dart`، `lib/presentation/bindings/` | اختبارات مسار محمي واستعادة جلسة وفشل الاتصال |
| 11 | GET/POST/PUT/DELETE الحقيقية مع int32 وتحديث بعد النجاح ودعم 2xx دون جسم | `lib/data/datasources/category_remote_data_source.dart`، `lib/data/models/category_model.dart`، `lib/data/repositories/category_repository_impl.dart` | Swagger واختبارات محلية. CRUD الحية قيد التحقق |
| 12 | حالات Rx للقائمة والتحميل والتحديث والإرسال والخطأ، منع التكرار وحفظ القائمة عند تعطل التحديث | `lib/presentation/controllers/category_controller.dart` | اختبار حالات Controller ومنع التكرار |
| 13 | Material 3، أزرق #2563EB، خلفية #F8FAFC، بطاقات، إضافة وتعديل وتأكيد حذف، Obx، تحميل وخطأ وفراغ وسحب للتحديث | `lib/core/theme/app_theme.dart`، `lib/presentation/views/`، `lib/presentation/widgets/` | اختبارات حالات العرض والسحب وفشل الحفظ داخل النافذة |
| 14 | تصريح الإنترنت وHTTP للمضيف المحدد وتوثيق أمان HTTP وGetStorage | `android/app/src/main/AndroidManifest.xml`، `android/app/src/main/res/xml/network_security_config.xml`، `README.md` | فحص ملفات Android. راجع حالة بناء APK في تقرير الاختبارات |
| 15 | اختبارات التخزين والنماذج والأخطاء والتحقق وController والواجهة والتجديد والخروج | `test/` | نتائج آخر تشغيل في تقرير الاختبارات |
| 16 | pub get وformat وanalyze وtest وبناء APK عند توفر الأدوات | `TEST_REPORT.md` | نتائج الأوامر الفعلية في التقرير |
| 17 | اختبارات API بحساب مأذون وتصنيف مؤقت وحذفه بعد اختبار CRUD | `API_CONTRACT.md`، `TEST_REPORT.md` | الطلبات العامة فُحصت. لم يتوفر حساب مأذون لاختبارات النجاح |
| 18 | README بالعربية وعقد API وتقرير الاختبارات وقائمة المتطلبات | `README.md`، `API_CONTRACT.md`، `TEST_REPORT.md`، هذا الملف | الوثائق مرفقة |
| 19 | ملفات Flutter وAndroid والاختبارات وملف lock وgitignore دون نشر | `lib/`، `android/`، `test/`، `pubspec.yaml`، `pubspec.lock`، `.gitignore` | تحقق من الملفات المحلية. لم يُرفع المشروع إلى مستودع بعيد |
| 20 | قبول الواجب وإثبات عمل كل المسارات | `TEST_REPORT.md` | التحقق المحلي موضح في التقرير. قبول التشغيل الحي يعتمد على اختبار الحساب وCRUD |
