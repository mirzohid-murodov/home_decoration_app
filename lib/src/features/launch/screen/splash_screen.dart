import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:home_decor_app/src/core/color/app_colors.dart';
import 'package:home_decor_app/src/features/launch/screen/auth_screen.dart';
import '../../../core/gen/assets.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Future.microtask(() {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AuthScreen()),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.purple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInDown(child: SvgPicture.asset(Assets.icons.logo)),
            const SizedBox(height: 10),
            ZoomIn(
              delay: Duration(milliseconds: 1000),
              child: Text(
                'HOME',
                style: GoogleFonts.poppins(
                  color: AppColors.white,
                  fontSize: 59,
                  fontWeight: FontWeight.w600,
                  height: 1.0,
                ),
              ),
            ),
            ZoomIn(
              delay: Duration(milliseconds: 1500),
              child: Text(
                'DECOR',
                style: GoogleFonts.inter(
                  color: AppColors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 14,
                  height: 1.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
