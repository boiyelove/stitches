class AppConstants {
  // App Info
  static const String appName = 'Legal Village';
  static const String appVersion = '1.0.0';
  
  // API (Mock)
  static const String apiBaseUrl = 'https://api.legalvillage.com';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // File Upload
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedFileTypes = [
    'pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png',
  ];
  
  // Cache
  static const Duration cacheExpiry = Duration(hours: 24);
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxTitleLength = 100;
  static const int maxDescriptionLength = 5000;
  
  // UI
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration snackbarDuration = Duration(seconds: 3);
}
