import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor_app/src/core/theme/app_theme.dart';
import 'package:home_decor_app/src/features/launch/screen/splash_screen.dart';
import 'package:home_decor_app/src/features/onboarding/cubit/onboarding_cubit.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => OnboardingCubit())],
      child: const HomeDecor(),
    ),
  );
}

class HomeDecor extends StatelessWidget {
  const HomeDecor({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Home Decor App',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: SplashScreen(),
    );
  }
}
