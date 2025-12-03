import 'package:bloc/bloc.dart';
import 'package:home_decor_app/src/features/onboarding/cubit/onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingSuccessState());

  int currentIndex = 0;

  void onTap(int index) {
    currentIndex = index;
    emit(OnboardingSuccessState(currentIndex: index));
  }

  void counter() {
    currentIndex++;
    print(currentIndex);
    emit(OnboardingSuccessState(currentIndex: currentIndex));
  }
}