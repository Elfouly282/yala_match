import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'api/dio_helper.dart';
import 'api/internet_connection_checker.dart';
import 'notifcations/fcm_service.dart';
import 'save data/save_data.dart';
import 'security/security_helper.dart';
import 'zone/zone_storage.dart';

final GetIt getIt = GetIt.instance;

Future<void> initAppModule() async {
  final cacheHelper = CacheHelper();
  await cacheHelper.init();
  getIt.registerLazySingleton<CacheHelper>(() => cacheHelper);

  final securityHelper = SecurityHelper();
  getIt.registerLazySingleton<SecurityHelper>(() => securityHelper);

  final authStorage = AuthStorage(getIt<SecurityHelper>());
  await authStorage.migrateFromCacheIfNeeded(cacheHelper);
  await authStorage.loadFromSecure();

  getIt.registerLazySingleton<AuthStorage>(() => authStorage);

  final zoneStorage = ZoneStorage(cacheHelper);
  zoneStorage.loadFromCache();
  getIt.registerLazySingleton<ZoneStorage>(() => zoneStorage);

  await DioHelper.init();
  getIt.registerLazySingleton<DioHelper>(() => DioHelper());

  getIt.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker(),
  );
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  final fcmService = FcmService();
  await fcmService.initialize();
  getIt.registerLazySingleton<FcmService>(() => fcmService);


}
