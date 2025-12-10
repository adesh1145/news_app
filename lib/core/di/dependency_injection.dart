import 'package:get/get.dart';
import '../theme/theme_controller.dart';
import '../localization/localization_controller.dart';
import '../network/api_client.dart';
import '../../features/news/data/datasources/news_remote_datasource.dart';
import '../../features/news/data/repositories/news_repository_impl.dart';
import '../../features/news/domain/repositories/news_repository.dart';
import '../../features/news/presentation/controllers/news_controller.dart';
import '../../features/notifications/data/services/fcm_service.dart';
import '../../features/notifications/presentation/controllers/notification_controller.dart';

/// Dependency injection setup using GetX
class DependencyInjection {
  DependencyInjection._();

  /// Initialize all dependencies
  static Future<void> init() async {
    // Core Controllers
    Get.put(ThemeController(), permanent: true);
    Get.put(LocalizationController(), permanent: true);

    // Network
    Get.put(ApiClient(), permanent: true);

    // FCM Service
    Get.put(FcmService(), permanent: true);
    Get.put(NotificationController(), permanent: true);

    // News Feature
    _initNewsFeature();
  }

  /// Initialize news feature dependencies
  static void _initNewsFeature() {
    // Data Sources
    Get.lazyPut<NewsRemoteDataSource>(
      () => NewsRemoteDataSourceImpl(apiClient: Get.find<ApiClient>()),
    );

    // Repositories
    Get.lazyPut<NewsRepository>(
      () => NewsRepositoryImpl(
        remoteDataSource: Get.find<NewsRemoteDataSource>(),
      ),
    );

    // Controllers
    Get.lazyPut<NewsController>(
      () => NewsController(repository: Get.find<NewsRepository>()),
    );
  }
}
