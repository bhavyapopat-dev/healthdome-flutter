import 'package:flutter/material.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class AppbarLeadingCircleImage extends StatelessWidget {
  AppbarLeadingCircleImage({Key? key, this.imagePath, this.onTap, this.margin})
      : super(key: key);

  final String? imagePath;
  final Function? onTap;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(30.h),
        onTap: () {
          onTap?.call();
        },
        child: CustomImageView(
          imagePath: imagePath!,
          height: 60.h,
          width: 60.h,
          fit: BoxFit.contain,
          radius: BorderRadius.circular(30.h),
        ),
      ),
    );
  }
}
