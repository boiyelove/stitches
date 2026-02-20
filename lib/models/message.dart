class Message {
  final String id;
  final String caseId;
  final String senderId;
  final String content;
  final DateTime timestamp;
  final bool isRead;
  final String? attachmentUrl;

  const Message({
    required this.id,
    required this.caseId,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.isRead = false,
    this.attachmentUrl,
  });

  Message copyWith({
    String? id,
    String? caseId,
    String? senderId,
    String? content,
    DateTime? timestamp,
    bool? isRead,
    String? attachmentUrl,
  }) {
    return Message(
      id: id ?? this.id,
      caseId: caseId ?? this.caseId,
      senderId: senderId ?? this.senderId,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
    );
  }
}

