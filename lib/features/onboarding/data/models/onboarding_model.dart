class OnboardingModel {
  String title;
  String description;
  String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}

abstract class OnboardingData {
  static List<OnboardingModel> item = [
    OnboardingModel(
      title: 'Various Collections Of TheLatest Products',
      description:
          'Urna amet, suspendisse ullamcorper ac elit diamfacilisis cursus vestibulum.',
      image: 'assets/images/one.gif',
    ),
    OnboardingModel(
      title: 'Complete Collection Of Colors And Sizes',
      description:
          'Urna amet, suspendisse ullamcorper ac elit diamfacilisis cursus vestibulum.',
      image: 'assets/images/two.gif',
    ),
    OnboardingModel(
      title: 'Find The Most Suitable Outfit For You',
      description:
          'Urna amet, suspendisse ullamcorper ac elit diamfacilisis cursus vestibulum.',
      image: 'assets/images/three.gif',
    ),
  ];
}
