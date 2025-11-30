import 'package:phat_nguoi/features/home/presentation/home_binding.dart';
import 'package:phat_nguoi/features/home/presentation/home_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:phat_nguoi/features/splash/presentation/splash_binding.dart';
import 'package:phat_nguoi/features/splash/presentation/splash_view.dart';
import 'package:phat_nguoi/main/domain/routes/app/app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> features = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    )
  ];
}
