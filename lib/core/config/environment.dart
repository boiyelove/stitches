enum Environment { development, staging, production }

class EnvironmentConfig {
  static Environment current = Environment.development;

  static String get apiBaseUrl {
    return switch (current) {
      Environment.development => 'http://localhost:3000',
      Environment.staging => 'https://staging-api.legalvillage.com',
      Environment.production => 'https://api.legalvillage.com',
    };
  }

  static bool get isProduction => current == Environment.production;
  static bool get isDevelopment => current == Environment.development;
  static bool get isStaging => current == Environment.staging;

  static String get environmentName => current.name;
}
