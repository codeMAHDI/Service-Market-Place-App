class ChatConversation {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final String avatar;
  final bool isUnread;
  final bool isOnline;

  ChatConversation({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatar,
    this.isUnread = false,
    this.isOnline = false,
  });
}

class ChatMessage {
  final String senderId;
  final String text;
  final String time;
  final bool isMe;

  ChatMessage({
    required this.senderId,
    required this.text,
    required this.time,
    required this.isMe,
  });
}
