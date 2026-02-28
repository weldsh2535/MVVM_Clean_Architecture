enum Environment { development, staging, production }

class AppConfig {
  static late Environment currentEnvironment;

  static void setEnvironment(Environment env) {
    currentEnvironment = env;
  }

  static String get apiBaseUrl {
    switch (currentEnvironment) {
      case Environment.development:
        return 'https://dev.api.example.com';
      case Environment.staging:
        return 'https://staging.api.example.com';
      case Environment.production:
        return 'https://api.example.com';
    }
  }

  static bool get isProduction => currentEnvironment == Environment.production;
  static bool get isDevelopment => currentEnvironment == Environment.development;
  static bool get isStaging => currentEnvironment == Environment.staging;
}