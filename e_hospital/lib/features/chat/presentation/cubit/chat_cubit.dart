import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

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

class ChatCubit extends Cubit<ChatState> {
  ChatCubit({required this.chatRepository}) : super(const ChatInitial());

  final ChatRepository chatRepository;

  Future<void> loadChatThreads(String userId) async {
    emit(const ChatLoading());
    try {
      final list = await chatRepository.getChatThreads(userId);
      emit(ChatThreadsLoaded(list));
    } on Exception catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> loadChatMessages(String threadId) async {
    emit(const ChatLoading());
    try {
      final list = await chatRepository.getMessages(threadId);
      emit(ChatMessagesLoaded(list));
    } on Exception catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> sendMessage({
    required String threadId,
    required String senderId,
    required String receiverId,
    required String text,
  }) async {
    try {
      await chatRepository.sendMessage(
        threadId: threadId,
        senderId: senderId,
        receiverId: receiverId,
        text: text,
      );
      final list = await chatRepository.getMessages(threadId);
      emit(ChatMessagesLoaded(list));
    } on Exception catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }
}
