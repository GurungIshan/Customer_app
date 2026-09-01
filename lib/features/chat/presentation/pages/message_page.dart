import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/chat_event.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/chat_state.dart';

class MessagePage extends StatefulWidget {
  final int receiverId;
  final bool isGroup;
  final int myUserId = 1;

  const MessagePage({
    super.key,
    required this.receiverId,
    required this.isGroup,
  });

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  // late ChatBloc chatBloc;
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Load messages initially
    if (widget.isGroup) {
      // context.read<ChatBloc>().add(LoadGroupChatEvent(widget.chatId));
    } else {
      context.read<ChatBloc>().add(LoadPrivateChatEvent(widget.receiverId));
    }
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    // chatBloc.close();
    super.dispose();
  }

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    final msgText = messageController.text.trim();
    messageController.clear();
    scrollToBottom();

    final msg = ChatMessageEntity(
      senderId: widget.myUserId,
      receiverId: widget.receiverId,
      messageText: msgText,
      // createdAt: DateTime.now(),
      id: 0,
      sentAt: DateTime.now(),
    );

    if (widget.isGroup) {
      // chatBloc.add(SendGroupMessageEvent(msg));
    } else {
      context.read<ChatBloc>().add(SendPrivateMessageEvent(msg));
    }
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!scrollController.hasClients) return;
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isGroup ? "Group Chat" : "Private Chat"),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ChatBloc, ChatState>(
              listener: (context, state) {
                if (state is ChatLoadedState) scrollToBottom();
              },
              builder: (context, state) {
                if (state is ChatLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ChatLoadedState) {
                  final messages = state.messages;
                  return ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      final isMe = msg.senderId == widget.myUserId;

                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isMe ? Colors.blue : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: isMe
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              if (widget.isGroup && !isMe)
                                Text(
                                  "User ${msg.senderId}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              Text(
                                msg.messageText,
                                style: TextStyle(
                                  color: isMe ? Colors.white : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }

                return const Center(child: Text("No messages"));
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.grey.shade200,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send, color: Colors.blue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
