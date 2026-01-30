import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Widget to display "Tija" text with proper branding
/// T in green, IJA in black
class TijaText extends StatelessWidget {
  final double fontSize;
  final FontWeight fontWeight;

  const TijaText({
    Key? key,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w600,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'T',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: AppColors.tijaGreen,
              fontFamily: 'Inter',
            ),
          ),
          TextSpan(
            text: 'ija',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: AppColors.tijaBlack,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}
