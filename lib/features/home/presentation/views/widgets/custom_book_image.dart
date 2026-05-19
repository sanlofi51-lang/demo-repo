import 'package:booklyapp/core/widgets/custom_error_widget.dart';
import 'package:booklyapp/core/widgets/custom_loading.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CustomBookImage extends StatelessWidget {
  const CustomBookImage({super.key, required this.linkImage});
  final String linkImage;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 2.6 / 4,
        child: CachedNetworkImage(
          height: 100,
          fit: BoxFit.cover,
          placeholder: (context, url) => CustomLoadingLoadingIndicator(),
          imageUrl: linkImage,
          errorWidget: (context, url, error) =>
              CustomErrorWidget(errmsg: "NoLoading"),
        ),
      ),
    );
  }
}
