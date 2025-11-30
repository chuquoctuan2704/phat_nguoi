import 'package:phat_nguoi/core/resources/asset_paths/assets_paths.dart';

class ImagePaths {
  static String get logo => _getImagePath('logo.png');
  static String get logoImage => _getSVGPath('logo.svg');

  static String get checkOTo => _getImagePath('check-phat-nguoi-o-to.jpg');
  static String get checkXeMay => _getImagePath('check-phat-nguoi-xe-may.jpg');
  static String get checkXeMayDien =>
      _getImagePath('check-phat-nguoi-xe-may-dien.jpg');

  /// Not change
  static String _getImagePath(String imageName) {
    return AssetsPaths.images + imageName;
  }

  static String _getSVGPath(String imageName) {
    return AssetsPaths.svg + imageName;
  }
}
