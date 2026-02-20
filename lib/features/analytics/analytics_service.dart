import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnalyticsEvent {
  final String name;
  final Map<String, dynamic> properties;
  final DateTime timestamp;

  AnalyticsEvent({
    required this.name,
    required this.properties,
    required this.timestamp,
  });
}

class AnalyticsService {
  final List<AnalyticsEvent> _events = [];

  void logEvent(String name, {Map<String, dynamic>? properties}) {
    final event = AnalyticsEvent(
      name: name,
      properties: properties ?? {},
      timestamp: DateTime.now(),
    );
    _events.add(event);
    // In production, send to analytics service (Firebase, Mixpanel, etc.)
  }

  void logScreenView(String screenName) {
    logEvent('screen_view', properties: {'screen_name': screenName});
  }

  void logCaseCreated(String caseId, String category) {
    logEvent('case_created', properties: {
      'case_id': caseId,
      'category': category,
    });
  }

  void logMessageSent(String caseId) {
    logEvent('message_sent', properties: {'case_id': caseId});
  }

  void logDocumentUploaded(String caseId, int fileCount) {
    logEvent('document_uploaded', properties: {
      'case_id': caseId,
      'file_count': fileCount,
    });
  }

  void logLogin(String userId, String role) {
    logEvent('login', properties: {
      'user_id': userId,
      'role': role,
    });
  }

  void logLogout(String userId) {
    logEvent('logout', properties: {'user_id': userId});
  }

  List<AnalyticsEvent> get events => _events;
}

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return AnalyticsService();
});
