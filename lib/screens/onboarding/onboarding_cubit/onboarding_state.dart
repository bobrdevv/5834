class OnboardingState {
  const OnboardingState({this.page = 0});
  final int page;
  OnboardingState copyWith({int? page}) => OnboardingState(page: page ?? this.page);
}
