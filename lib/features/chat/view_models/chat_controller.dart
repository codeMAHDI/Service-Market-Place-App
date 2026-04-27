import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

class ChatController extends GetxController {
  final conversations = <ChatConversation>[
    ChatConversation(
      id: '1',
      name: 'John Smith',
      lastMessage: 'Hello, are you here?',
      time: '1:20 PM',
      avatar: 'https://i.pravatar.cc/150?img=1',
      isUnread: true,
      isOnline: true,
    ),
    ChatConversation(
      id: '2',
      name: 'John Smith',
      lastMessage: 'Hello, are you here?',
      time: '1:20 PM',
      avatar: 'https://i.pravatar.cc/150?img=2',
      isUnread: true,
      isOnline: true,
    ),
    ChatConversation(
      id: '3',
      name: 'John Smith',
      lastMessage: 'Hello, are you here?',
      time: '1:20 PM',
      avatar: 'https://i.pravatar.cc/150?img=3',
      isUnread: false,
      isOnline: true,
    ),
    ChatConversation(
      id: '4',
      name: 'John Smith',
      lastMessage: 'Hello, are you here?',
      time: '1:20 PM',
      avatar: 'https://i.pravatar.cc/150?img=4',
      isUnread: false,
      isOnline: true,
    ),
  ].obs;

  final messages = <ChatMessage>[
    ChatMessage(
      senderId: 'me',
      text: 'Cras eget placerat diam. Aliquam mauris libero, semper vel nisi non, suscipit.',
      time: '09:55 am',
      isMe: true,
    ),
    ChatMessage(
      senderId: 'other',
      text: 'Sed ac ante dolor. Mauris nec erat vitae felis pharetra molestie vitae a nibh.',
      time: '09:57 am',
      isMe: false,
    ),
    ChatMessage(
      senderId: 'me',
      text: 'Duis eleifend, quam eu tristique egestas, justo justo vulputate?',
      time: '09:58 am',
      isMe: true,
    ),
    ChatMessage(
      senderId: 'other',
      text: 'Integer mauris nibh, tristique fringilla?',
      time: '10:00 am',
      isMe: false,
    ),
  ].obs;

  final messageController = TextEditingController();

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    messages.add(ChatMessage(
      senderId: 'me',
      text: messageController.text,
      time: '10:05 am',
      isMe: true,
    ));
    messageController.clear();
    update();
  }
}
