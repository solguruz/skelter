import 'package:flutter_dotenv/flutter_dotenv.dart';

enum AppFlavor { dev, prod, stage }

class AppConfig {
  static const _app_flavor = 'APP_FLAVOR';
  static const _dev = 'dev';
  static const _prod = 'prod';
  static const _stage = 'stage';

  /// Fetch app flavor from environment variables (`dart-define`)
  static AppFlavor get appFlavor {
    const flavor = String.fromEnvironment(_app_flavor, defaultValue: _prod);
    switch (flavor.toLowerCase()) {
      case _dev:
        return .dev;
      case _stage:
        return .stage;
      default:
        return .prod;
    }
  }

  static String get baseUrl {
    switch (appFlavor) {
      case .dev:
        return dotenv.env['DEV_API_BASE_URL'] ?? '';
      case .stage:
        return dotenv.env['STAGE_API_BASE_URL'] ?? '';
      case .prod:
        return dotenv.env['PROD_API_BASE_URL'] ?? '';
    }
  }

  static String getDioCertHash() {
    switch (appFlavor) {
      case .dev:
        return dotenv.env['CERT_HASH_DEV']?.trim() ?? '';
      case .stage:
        return dotenv.env['CERT_HASH_STAGE']?.trim() ?? '';
      case .prod:
        return dotenv.env['CERT_HASH_PROD']?.trim() ?? '';
    }
  }

  static String getClarityProjectId() {
    switch (appFlavor) {
      case .stage:
        return dotenv.env['CLARITY_PROJECT_ID_STAGE']?.trim() ?? '';
      case .prod:
        return dotenv.env['CLARITY_PROJECT_ID_PROD']?.trim() ?? '';
      case .dev:
        // Note: Dev flavor — Clarity analytics excluded
        return '';
    }
  }
}
