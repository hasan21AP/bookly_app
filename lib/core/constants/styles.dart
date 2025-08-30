import 'package:bookly/core/constants/colors.dart';
import 'package:bookly/core/constants/fonts.dart';
import 'package:bookly/core/utils/size_config.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static final titleSmall = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.6,
    fontWeight: FontWeight.w400,
    fontFamily: AppFonts.mainFont,
    color: AppColors.secondColor,
  );
  static final labelSmall = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.6,
    color: AppColors.secondColor,
    fontFamily: AppFonts.mainFont,
    fontWeight: FontWeight.w700,
  );
  static final titleMedium = TextStyle(
    fontSize: SizeConfig.defaultSize! * 2,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFont,
    color: AppColors.secondColor,
  );
  static final titleLarge = TextStyle(
    fontSize: SizeConfig.defaultSize! * 2.2,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.secondFont,
  );
  static final price = TextStyle(
    fontSize: SizeConfig.defaultSize! * 2,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.mainFont,
  );
  static final preview = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.5,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.preview,
    color: AppColors.secondColor,
  );
}
