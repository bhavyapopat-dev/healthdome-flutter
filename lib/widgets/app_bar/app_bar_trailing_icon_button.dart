import 'package:flutter/material.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

import '../custom_icon_button.dart';

class AppbarTrailingIconButton extends StatelessWidget {
  AppbarTrailingIconButton({Key? key, this.imagePath, this.onTap, this.margin})
      : super(key: key);

  final String? imagePath;
  final Function? onTap;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: GestureDetector(
        onTap: () {
          onTap?.call();
        },
        child: CustomIconButton(
          height: 60.h,
          width: 60.h,
          padding: EdgeInsets.all(16.h),
          decoration: IconButtonStyleHelper.fillGray,
          child: Container(),
          // child: CustomImageView(
          //   imagePath: ImageConstant.imgContrast,
          // ),
        ),
      ),
    );
  }
}
