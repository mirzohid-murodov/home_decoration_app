import 'package:home_decor_app/src/core/gen/assets.gen.dart';

abstract class OnboardingState {}

class OnboardingInitialState extends OnboardingState {}

class OnboardingErrorState extends OnboardingState {}

class OnboardingSuccessState extends OnboardingState {
  List<String> titles = [
    'Comfortable Space',
    'Modern Design',
    'Stylrd Living',
    'Relaxing Furniture'
  ];

  List<dynamic> images = [
    Assets.images.decorA,
    Assets.images.decorB,
    Assets.images.decorC,
    Assets.images.decorD
  ];


  final int? currentIndex;

  OnboardingSuccessState({this.currentIndex = 0});
}
