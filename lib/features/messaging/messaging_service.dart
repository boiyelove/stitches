import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/message.dart';

class MessagingService {
  final Map<String, List<Message>> _messagesByCaseId = {};

  List<Message> getMessages(String caseId) {
    return _messagesByCaseId[caseId] ?? [];
  }

  Future<Message> sendMessage({
    required String caseId,
    required String senderId,
    required String content,
    String? attachmentUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final message = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      caseId: caseId,
      senderId: senderId,
      content: content,
      timestamp: DateTime.now(),
      attachmentUrl: attachmentUrl,
    );

    if (!_messagesByCaseId.containsKey(caseId)) {
      _messagesByCaseId[caseId] = [];
    }

    _messagesByCaseId[caseId]!.add(message);
    return message;
  }

  Future<void> markAsRead(String messageId, String caseId) async {
    await Future.delayed(const Duration(milliseconds: 100));

    final messages = _messagesByCaseId[caseId];
    if (messages != null) {
      final index = messages.indexWhere((m) => m.id == messageId);
      if (index != -1) {
        messages[index] = messages[index].copyWith(isRead: true);
      }
    }
  }
}

final messagingServiceProvider = Provider<MessagingService>((ref) {
  return MessagingService();
});

class MessageListNotifier extends StateNotifier<List<Message>> {
  MessageListNotifier(this.ref, this.caseId) : super([]) {
    loadMessages();
  }

  final Ref ref;
  final String caseId;

  Future<void> loadMessages() async {
    state = ref.read(messagingServiceProvider).getMessages(caseId);
  }

  Future<void> sendMessage({
    required String senderId,
    required String content,
    String? attachmentUrl,
  }) async {
    await ref.read(messagingServiceProvider).sendMessage(
          caseId: caseId,
          senderId: senderId,
          content: content,
          attachmentUrl: attachmentUrl,
        );
    await loadMessages();
  }
}

final messageListProvider = StateNotifierProvider.family<MessageListNotifier, List<Message>, String>(
  (ref, caseId) {
    return MessageListNotifier(ref, caseId);
  },
);
