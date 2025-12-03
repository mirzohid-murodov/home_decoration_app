import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:home_decor_app/src/core/color/app_colors.dart';
import 'package:home_decor_app/src/core/widget/app_button.dart';
import 'package:home_decor_app/src/features/onboarding/screen/onboarding_screen.dart';
import '../widget/logo_widget.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(child: LogoWidget(color: AppColors.purple)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 70),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.leagueSpartan(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                AppButton(
                  text: "Log In",
                  bColor: AppColors.purple,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OnboardingScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 7),
                AppButton(
                  text: "Sign Up",
                  bColor: AppColors.lightPurple,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OnboardingScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.06),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
