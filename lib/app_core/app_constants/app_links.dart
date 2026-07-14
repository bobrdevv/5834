import 'dart:io' show Platform;

abstract final class AppLinks {
  static const privacyPolicy        = 'https://telegra.ph/Privacy-Policy-for-Anglera-06-04';
  static const privacyPolicyAndroid = 'https://telegra.ph/Privacy-Policy-for-DeepLoot-06-04';
  static const termsOfUse           = 'https://telegra.ph/Terms-and-Conditions-for-Anglera-06-04';
  static String get platformPrivacyPolicy =>
      Platform.isIOS ? privacyPolicy : privacyPolicyAndroid;
}
