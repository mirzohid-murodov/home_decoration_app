import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:home_decor_app/src/core/color/app_colors.dart';
import 'package:home_decor_app/src/core/widget/app_button.dart';
import 'package:home_decor_app/src/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:home_decor_app/src/features/onboarding/cubit/onboarding_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          if (state is OnboardingInitialState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is OnboardingErrorState) {
            return Center(child: Text("Xato keldi"));
          } else if (state is OnboardingSuccessState) {
            int? currentIndex = state.currentIndex;
            final images = state.images;
            return Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.6,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.lightPurple,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(34),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.55,
                      width: double.infinity,
                      child: PageView.builder(
                        controller: controller,
                        onPageChanged: (index) {
                          context.read<OnboardingCubit>().onTap(index);
                        },
                        itemCount: images.length,
                        itemBuilder: (context, index) {
                          return images[index].image(fit: BoxFit.fill);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Visibility(
                  visible: currentIndex == 0,
                  child: Text(
                    'Comfortable Space',
                    style: GoogleFonts.poppins(
                      color: AppColors.purple,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Visibility(
                  visible: currentIndex == 1,
                  child: Text(
                    'Modern Design',
                    style: GoogleFonts.poppins(
                      color: AppColors.purple,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Visibility(
                  visible: currentIndex == 2,
                  child: Text(
                    'Styled Living',
                    style: GoogleFonts.poppins(
                      color: AppColors.purple,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Visibility(
                  visible: currentIndex == 3,
                  child: Text(
                    'Relaxing Furniture',
                    style: GoogleFonts.poppins(
                      color: AppColors.purple,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(36, 20, 36, 0),
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.leagueSpartan(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: List.generate(
                          images.length,
                          (i) => InkWell(
                            onTap: () {
                              controller.jumpToPage(i);
                            },
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.ease,
                              margin: EdgeInsets.only(right: 5),
                              height: 9,
                              width: currentIndex == i ? 25 : 13,
                              decoration: BoxDecoration(
                                color: currentIndex == i
                                    ? AppColors.purple
                                    : AppColors.lightPurple,
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                      ),
                      AppButton(
                        onTap: () {
                          if (currentIndex != 3) {
                            context.read<OnboardingCubit>().counter();
                            controller.nextPage(
                              duration: Duration(milliseconds: 200),
                              curve: Curves.easeIn,
                            );
                          }
                        },
                        text: currentIndex == 3 ? "Get Started" : "Next",
                        bColor: AppColors.purple,
                        width: currentIndex == 3 ? 170 : 150,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
              ],
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
