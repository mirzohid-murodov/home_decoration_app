import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/gen/assets.gen.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          Assets.icons.logo,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
        const SizedBox(height: 10),
        Text(
          'HOME',
          style: GoogleFonts.poppins(
            color: color,
            fontSize: 59,
            fontWeight: FontWeight.w600,
            height: 1.0,
          ),
        ),
        Text(
          'DECOR',
          style: GoogleFonts.inter(
            color: color,
            fontSize: 34,
            fontWeight: FontWeight.w400,
            letterSpacing: 14,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}
