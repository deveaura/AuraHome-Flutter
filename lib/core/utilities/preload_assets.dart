import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

class PreloadAssets {
  ///
  /// Pre-caching images in the web doesn't provide any meaningful benefits
  /// since caching is handled by the browser. Therefor, this method doesn't
  /// exits immediately in the web.
  ///
  static Future<void> init(BuildContext context) async {
    final rasterImageList = [
      AssetImage(RasterAsset.appLogoDark),
      AssetImage(RasterAsset.appLogoLight),
      AssetImage(RasterAsset.fullAppLogoDark),
      AssetImage(RasterAsset.fullAppLogoLight),
    ];

    for (final assetImage in rasterImageList) {
      await precacheImage(assetImage, context);
    }
  }
}
