// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:e_hospital/features/chat/presentation/cubit/chat_state.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_avatar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PatientChatsScreen extends StatefulWidget {
  const PatientChatsScreen({super.key});

  @override
  State<PatientChatsScreen> createState() => _PatientChatsScreenState();
}

class _PatientChatsScreenState extends State<PatientChatsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().loadChatThreads(AppConstants.seedPatientUserId);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar:
            const EhAppBar(title: 'Consultation Chats', showBackButton: false),
        body: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            if (state is ChatLoading) {
              return const EhLoading(message: 'Loading chat threads...');
            }
            if (state is ChatThreadsLoaded) {
              if (state.threads.isEmpty) {
                return const Center(
                    child: Text('No active doctor consultations'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.threads.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final t = state.threads[index];
                  return EhCard(
                    onTap: () => context.push(
                      RouteNames.patientChats,
                      extra: {'threadId': t.id},
                    ),
                    child: Row(
                      children: [
                        const EhAvatar(name: 'Dr. Sarah Smith'),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Dr. Sarah Smith',
                                  style: AppTextStyles.titleMedium),
                              const SizedBox(height: 4),
                              Text(t.lastMessage ?? 'Tap to chat',
                                  style: AppTextStyles.bodySmall),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: Text('No active chats'));
          },
        ),
      );
}
