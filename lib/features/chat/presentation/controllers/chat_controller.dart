// import 'dart:async';

// import 'package:flutter/foundation.dart';

// import '../../domain/entities/chat_message.dart';
// import '../../domain/usecases/get_private_chat_history.dart';
// import '../../domain/usecases/send_private_message.dart';

// /// Simple controller based on ChangeNotifier. Keeps presentation independent from packages like bloc/provider.
// class ChatController extends ChangeNotifier {
//   final GetMessages _getMessages;
//   final SendMessage _sendMessage;
//   final String conversationId;

//   final List<ChatMessage> _messages = [];
//   List<ChatMessage> get messages => List.unmodifiable(_messages);

//   StreamSubscription<List<ChatMessage>>? _sub;

//   ChatController({
//     required GetMessages getMessages,
//     required SendMessage sendMessage,
//     required this.conversationId,
//   }) : _getMessages = getMessages,
//        _sendMessage = sendMessage {
//     _listen();
//   }

//   void _listen() {
//     _sub = _getMessages.call(conversationId).listen((list) {
//       _messages
//         ..clear()
//         ..addAll(list);
//       notifyListeners();
//     });
//   }

//   Future<void> send(String senderId, String text) async {
//     final message = ChatMessage(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       senderId: senderId,
//       text: text,
//       timestamp: DateTime.now(),
//     );
//     await _sendMessage.call(conversationId, message);
//   }

//   @override
//   void dispose() {
//     _sub?.cancel();
//     super.dispose();
//   }
// }
