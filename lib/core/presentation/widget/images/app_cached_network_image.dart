import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:phat_nguoi/core/presentation/widget/images/app_image_cache_manager.dart';
import 'package:phat_nguoi/core/resources/app_edge_insets.dart';

Widget defaultErrorWidgetBuilder(
  BuildContext context,
  String url,
  dynamic error,
) =>
    Container();

class AppCachedNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final Alignment alignment;
  final PlaceholderWidgetBuilder? placeholder;
  final BoxFit? fit;
  final LoadingErrorWidgetBuilder errorWidget;
  final ImageWidgetBuilder? imageBuilder;

  const AppCachedNetworkImage({
    Key? key,
    required this.imageUrl,
    this.width,
    this.height,
    this.alignment = Alignment.center,
    this.placeholder,
    this.fit,
    this.imageBuilder,
    this.errorWidget = defaultErrorWidgetBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // if (imageUrl == null ||
    //     imageUrl!.startsWith("http") == false ||
    //     Uri.tryParse(imageUrl!) == null) {
    //   return errorWidget.call(context, imageUrl ?? '', null);
    // }
    final screenSize = MediaQuery.of(context).size;
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      imageBuilder: imageBuilder,
      width: width,
      height: height,
      alignment: alignment,
      placeholder: placeholder ??
          (context, string) => const Padding(
                padding: AppEdgeInsets.all10,
                child: CircularProgressIndicator(),
              ),
      fit: fit,
      errorWidget: errorWidget,
      memCacheWidth: screenSize.width.toInt(),
      cacheManager: AppImageCacheManager(),
    );
  }
}
