import 'package:flutter/material.dart';
import 'package:doctor_hunt/generated/colors.gen.dart';

class TextStyles {
  static const TextStyle font14GreyBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.grey,
  );
  static const TextStyle font16WhiteBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static const TextStyle font14BlackRegular = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );
  static const TextStyle font18BlackBold = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static const TextStyle subheading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle font24BlackBold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );
  static const TextStyle font28BlackRegular = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );
  // ---- Headings ----

  static TextStyle font22BlackBold = const TextStyle(
    fontSize: 22,

    fontWeight: FontWeight.bold,

    color: Color(0xFF1D1D1D),
  );

  // ---- Body / subtitle ----

  static TextStyle font13GreyRegular = TextStyle(
    fontSize: 13,

    fontWeight: FontWeight.normal,

    color: Colors.grey.shade600,

    height: 1.5,
  );

  static TextStyle font12GreyRegular = TextStyle(
    fontSize: 12,

    fontWeight: FontWeight.normal,

    color: Colors.grey.shade600,

    height: 1.4,
  );
  static TextStyle font14BlackMedium = const TextStyle(
    fontSize: 14,

    fontWeight: FontWeight.w500,

    color: Color(0xFF1D1D1D),
  );

  static TextStyle font14GreyRegular = TextStyle(
    fontSize: 14,

    fontWeight: FontWeight.normal,
    color: Colors.grey.shade400,
  );

  static TextStyle font13PrimaryMedium = TextStyle(
    fontSize: 13,

    fontWeight: FontWeight.w600,

    color: ColorName.primaryColor,
  );

  static TextStyle font20PrimaryBold = TextStyle(
    fontSize: 20,

    fontWeight: FontWeight.bold,

    color: ColorName.primaryColor,
  );
}
