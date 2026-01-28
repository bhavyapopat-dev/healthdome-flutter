import 'package:flutter/material.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class SymptomTagsSectionItemWidget extends StatelessWidget {
  const SymptomTagsSectionItemWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RawChip(
      padding: EdgeInsets.only(
        left: 6.8.h,
        top: 6.h,
        bottom: 6.h,
      ),
      showCheckmark: false,
      labelPadding: EdgeInsets.zero,
      label: Text(
        "runny nose",
        style: TextStyle(
          color: appTheme.blueGray700,
          fontSize: 12.7512,
          fontFamily: 'Plus Jakarta Sans',
          fontWeight: FontWeight.w600,
        ),
      ),
      deleteIcon: CustomImageView(
        imagePath: "assets/icons/delete.png",
        height: 16.h,
        width: 16.h,
        margin: EdgeInsets.only(left: 4.h),
      ),
      onDeleted: () {},
      selected: false,
      backgroundColor: appTheme.gray100,
      selectedColor: theme.colorScheme.primary,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        side: BorderSide.none,
        borderRadius: BorderRadius.circular(8.h),
      ),
      onSelected: (value) {},
    );
  }
}
