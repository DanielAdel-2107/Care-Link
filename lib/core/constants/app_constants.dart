import 'package:care_link/core/utilies/assets/lotties/app_lotties.dart';
import 'package:care_link/features/on_boarding/models/on_boarding_model.dart';

class AppConstants {
  // on boarding list
  static List<OnBoardingStepModel> onBoardingList = <OnBoardingStepModel>[
    OnBoardingStepModel(
      image: AppLotties.healthDataLottie,
      title: "All Your Medical Data in One Place",
      subTitle:
          "Keep your health info organized — medications, allergies, surgeries, chronic conditions, and lab results, all safely stored.",
    ),
    OnBoardingStepModel(
      image: AppLotties.qrAccessLottie,
      title: "Share Your Medical Info Instantly",
      subTitle:
          "Your personal QR Code lets doctors and visitors access your essential health details quickly and securely.",
    ),
    OnBoardingStepModel(
      image: AppLotties.aiAssistantLottie,
      title: "Ask Anything. Get Instant Answers.",
      subTitle:
          "Get clear explanations about medications, lab tests, symptoms, or chronic conditions from your AI assistant anytime.",
    ),
    OnBoardingStepModel(
      image: AppLotties.privacyLottie,
      title: "Your Data. Fully Protected.",
      subTitle:
          "Your medical information is securely stored and only you can access and control it.",
    ),
  ];
  static final String qrCodeUrl = "http://carelink.somee.com/";
}
