enum Flavor { staging, beta, production }

class FlavorConfig {
  final Flavor flavor;
  final String appName;
  final String appIdSuffix;
  final String baseApiUrl;
  final String sentryDsn;

  FlavorConfig._internal({
    required this.flavor,
    required this.appName,
    required this.appIdSuffix,
    required this.baseApiUrl,
    required this.sentryDsn,
  });

  static FlavorConfig? _instance;

  static FlavorConfig get instance {
    if (_instance == null) {
      throw Exception(
        'FlavorConfig not initialized. Call FlavorConfig.initialize() first.',
      );
    }
    return _instance!;
  }

  static void initialize({
    required Flavor flavor,
    required String appName,
    required String appIdSuffix,
    required String baseApiUrl,
    required String sentryDsn,
  }) {
    _instance = FlavorConfig._internal(
      flavor: flavor,
      appName: appName,
      appIdSuffix: appIdSuffix,
      baseApiUrl: baseApiUrl,
      sentryDsn: sentryDsn,
    );
  }

  bool get isStaging => flavor == Flavor.staging;
  bool get isBeta => flavor == Flavor.beta;
  bool get isProduction => flavor == Flavor.production;

  String get flavorName => flavor.name;

  // Helper for Shorebird update track
  String get shorebirdTrack {
    switch (flavor) {
      case Flavor.staging:
        return 'staging';
      case Flavor.beta:
        return 'beta';
      case Flavor.production:
        return 'stable';
    }
  }
}
