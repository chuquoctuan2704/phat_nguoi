import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:phat_nguoi/main/data/data_source/local/app_local_storage.dart';

class LocalBinding extends Bindings {
  @override
  Future<void> dependencies() async {
    await _bindingSharedPreferences();
  }

  Future<void> _bindingSharedPreferences() async {
    await Get.putAsync(() => SharedPreferences.getInstance());
    Get.put(AppLocalStorage(Get.find<SharedPreferences>()));
  }
}
