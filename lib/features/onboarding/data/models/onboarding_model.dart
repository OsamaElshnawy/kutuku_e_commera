class OnboardingModel {
  final String title;
  final String description;
  final String image;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}

abstract class OnboardingData {
  static const List<OnboardingModel> items = [
    OnboardingModel(
      title: 'Various Collections Of The Latest Products',
      description:
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
      image: 'assets/images/one.gif',
    ),
    OnboardingModel(
      title: 'Complete Collection Of Colors And Sizes',
      description:
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
      image: 'assets/images/two.gif',
    ),
    OnboardingModel(
      title: 'Find The Most Suitable Outfit For You',
      description:
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
      image: 'assets/images/three.gif',
    ),
  ];
}
