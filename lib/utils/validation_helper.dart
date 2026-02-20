class ValidationHelper {
  static String? validateTweetContent(String? content) {
    if (content == null || content.trim().isEmpty) {
      return 'Tweet content cannot be empty';
    }
    
    if (content.length > 280) {
      return 'Tweet exceeds 280 characters';
    }
    
    return null;
  }

  static String? validateScheduleTime(DateTime? scheduledTime) {
    if (scheduledTime == null) {
      return null;
    }
    
    final now = DateTime.now();
    if (scheduledTime.isBefore(now)) {
      return 'Scheduled time must be in the future';
    }
    
    return null;
  }

  static bool canPostTweet(String content, DateTime? scheduledTime) {
    return validateTweetContent(content) == null &&
           validateScheduleTime(scheduledTime) == null;
  }
}
