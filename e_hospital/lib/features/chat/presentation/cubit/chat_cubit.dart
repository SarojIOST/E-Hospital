import 'package:e_hospital/features/chat/presentation/cubit/chat_state.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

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
