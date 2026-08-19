import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ChatEvent {
  const ChatEvent();
}

class LoadChatThreads extends ChatEvent {
  const LoadChatThreads(this.userId);
  final String userId;
}

class LoadChatMessages extends ChatEvent {
  const LoadChatMessages(this.threadId);
  final String threadId;
}

class SendChatMessageEvent extends ChatEvent {
  const SendChatMessageEvent({
    required this.threadId,
    required this.senderId,
    required this.receiverId,
    required this.text,
  });
  final String threadId;
  final String senderId;
  final String receiverId;
  final String text;
}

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

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc({required this.chatRepository}) : super(const ChatInitial()) {
    on<LoadChatThreads>(_onLoadThreads);
    on<LoadChatMessages>(_onLoadMessages);
    on<SendChatMessageEvent>(_onSendMessage);
  }

  final ChatRepository chatRepository;

  Future<void> _onLoadThreads(
    LoadChatThreads event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatLoading());
    try {
      final list = await chatRepository.getChatThreads(event.userId);
      emit(ChatThreadsLoaded(list));
    } on Exception catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> _onLoadMessages(
    LoadChatMessages event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatLoading());
    try {
      final list = await chatRepository.getMessages(event.threadId);
      emit(ChatMessagesLoaded(list));
    } on Exception catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> _onSendMessage(
    SendChatMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      await chatRepository.sendMessage(
        threadId: event.threadId,
        senderId: event.senderId,
        receiverId: event.receiverId,
        text: event.text,
      );
      final list = await chatRepository.getMessages(event.threadId);
      emit(ChatMessagesLoaded(list));
    } on Exception catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }
}
