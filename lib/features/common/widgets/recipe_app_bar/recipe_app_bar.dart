import 'package:recipe_app_flutter/core/utils/colors.dart';
import 'package:recipe_app_flutter/core/utils/icons.dart';
import 'package:recipe_app_flutter/core/utils/styles.dart';
import 'package:recipe_app_flutter/features/common/widgets/icon_button_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class RecipeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RecipeAppBar({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Size get preferredSize => Size(double.infinity, 56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leading: IconButton(
        onPressed: () {
          context.pop();
        },
        icon: SvgPicture.asset(AppIcons.backArrow),
      ),
      centerTitle: true,
      title: Text(title, style: AppStyles.appBarT),
      actionsPadding: EdgeInsets.only(right: 37.w),
      actions: [
        IconButtonAppBar(
          icon: AppIcons.notification,
          backgroundColor: AppColors.pink,
          foregroundColor: AppColors.pinkSubC,
          onPressed: () {},
        ),
        SizedBox(width: 5.w),
        IconButtonAppBar(
          icon: AppIcons.search,
          backgroundColor: AppColors.pink,
          foregroundColor: AppColors.pinkSubC,
          onPressed: () {},
        ),
      ],
    );
  }
}
