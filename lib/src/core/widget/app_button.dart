import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../color/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    this.width = 200,
    this.height = 45,
    required this.bColor,
    required this.onTap
  });

  final String text;
  final double width;
  final double height;
  final Color bColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        elevation: WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(bColor),
        fixedSize: WidgetStatePropertyAll(Size(width, height))
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(
          color: bColor == AppColors.purple
              ? AppColors.darkPurple
              : AppColors.purpleGrey,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
