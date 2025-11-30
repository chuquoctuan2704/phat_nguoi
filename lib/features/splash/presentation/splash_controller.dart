import 'package:phat_nguoi/core/presentation/base_controller.dart';
import 'package:phat_nguoi/main/domain/routes/app/app_routes.dart';
import 'package:phat_nguoi/main/domain/routes/route_navigation.dart';

class SplashController extends BaseController {
  @override
  void onReady() {
    _goToNextScreen();
    super.onReady();
  }

  void _goToNextScreen() {
    Future.delayed(const Duration(seconds: 3), () {
      pushAndPop(AppRoutes.home);
    });
  }
}
