import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../services/api_links.dart';
import '../../services/image_service/app_images.dart';
import 'app_asset_image.dart';

class AppNetworkImage extends StatelessWidget {
  final String imagePath;
  final BoxFit fit;
  final BoxFit errorAndPlaceHolderFit;
  final double paddingValue;

  const AppNetworkImage(
      {super.key,
      required this.imagePath,
      this.fit = BoxFit.contain,
      this.errorAndPlaceHolderFit = BoxFit.contain,
      this.paddingValue = 0});

  @override
  Widget build(BuildContext context) {
    String imageServerUrl = ApiLinks.imagesUrl;
    String imageUrl = imageServerUrl + imagePath;
    final noImage = AppAssetImage(
      imagePath: AppImages.imagePlaceHolderIcon,
      fit: errorAndPlaceHolderFit,
    );

    if (imagePath.isEmpty || imagePath == '') {
      return noImage;
    }

    if (imagePath.toLowerCase().contains('.svg')) {
      return SvgPicture.network(
        imageUrl,
        fit: fit,
        placeholderBuilder: (context) => AppNetworkImage(
          imagePath: AppImages.imagePlaceHolderIcon,
          fit: errorAndPlaceHolderFit,
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: imageUrl,
      placeholder: (context, url) => AppNetworkImage(
        imagePath: AppImages.imagePlaceHolderIcon,
        fit: errorAndPlaceHolderFit,
      ),
      errorWidget: (context, url, error) => noImage,
      fit: errorAndPlaceHolderFit,
    );
  }
}