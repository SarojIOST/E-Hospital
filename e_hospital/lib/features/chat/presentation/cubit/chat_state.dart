// ignore_for_file: prefer_const_constructors
import 'package:e_hospital/shared/domain/entities/entities.dart';

abstract class ChatState {
  const ChatState();
}

class ChatInitial extends ChatState {
  const ChatInitial();
}

class ChatLoading extends ChatState {
  const ChatLoading();
}

class ChatThreadsLoaded extends ChatState {
  const ChatThreadsLoaded(this.threads);
  final List<ChatThreadEntity> threads;
}

class ChatMessagesLoaded extends ChatState {
  const ChatMessagesLoaded(this.messages);
  final List<ChatMessageEntity> messages;
}

class ChatFailure extends ChatState {
  const ChatFailure(this.message);
  final String message;
}
