import 'package:phat_nguoi/core/presentation/base_bindings.dart';
import 'package:phat_nguoi/main/presentation/binding/local/local_binding.dart';
import 'package:phat_nguoi/main/presentation/binding/network/network_binding.dart';

class MainBinding extends BaseBindings {
  @override
  Future<void> dependencies() async {
    /// register local
    await LocalBinding().dependencies();

    /// register network
    NetworkBinding().dependencies();

    super.dependencies();
  }

  @override
  void bindingsController() {}

  @override
  void bindingsRepository() {}

  @override
  void bindingsUseCase() {}
}
