import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_bloc.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_event.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_state.dart';
import 'package:mero_din_app/features/chat/presentation/pages/message_page.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  void initState() {
    context.read<AllMessageBloc>().add(LoadMessageList());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chats")),
      body: BlocBuilder<AllMessageBloc, AllMessageState>(
        builder: (context, state) {
          if (state is ChatListLoading) {
            return CircularProgressIndicator();
          }
          if (state is ChatListError) {
            return Center(child: Text(state.message));
          }
          if (state is ChatListLoaded) {
            if (state.messages.isEmpty) {
              return Center(child: Text("No Messages"));
            }
            return ListView.builder(
              itemCount: state.messages.length,
              itemBuilder: (context, index) {
                final chat = state.messages[index];

                return ListTile(
                  leading: CircleAvatar(
                    child: Icon(
                      chat.chatType == "group" ? Icons.group : Icons.person,
                    ),
                  ),
                  title: Text(chat.chatName ?? ""),
                  subtitle: Text(chat.lastMessage ?? ""),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MessagePage(
                          receiverId: chat.receiverId,
                          isGroup: (chat.chatType == "private") ? false : true,
                          // chatId: chat.chatId,
                        ),
                      ),
                    );

                    if (context.mounted) {
                      context.read<AllMessageBloc>().add(LoadMessageList());
                    }
                  },
                );
              },
            );
          }
          return Text("here is error");
          // return SizedBox.shrink();
        },
      ),
    );
  }
}
