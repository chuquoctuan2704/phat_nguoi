import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Folk from DefaultCacheManager (the default that CachedNetworkImage using)
class AppImageCacheManager extends CacheManager with ImageCacheManager {
  static final AppImageCacheManager _instance = AppImageCacheManager._();

  AppImageCacheManager._()
      : super(
          Config(
            "appLibCachedImageData",
            maxNrOfCacheObjects: 1000,
          ),
        );

  factory AppImageCacheManager() {
    return _instance;
  }
}
