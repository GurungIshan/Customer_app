// // data/repositories/chat_repository_impl.dart
// import 'package:mero_din_app/features/chat/data/datasources/chat_remote_datasource.dart';
// import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';

// import '../../domain/entities/chat_message_entity.dart';
// import '../../domain/repositories/chat_repository.dart';

// import '../models/chat_message_model.dart';

// class ChatRepositoryImpl implements ChatRepository {
//   final ChatRemoteDataSource remote;

//   ChatRepositoryImpl(this.remote);

//   @override
//   Future<List<ChatMessageEntity>> getPrivateHistory(int reciverID) async {
//     return await remote.fetchPrivateHistory(reciverID);
//   }

//   @override
//   Stream<ChatMessageEntity> getPrivateMessagesStream() {
//     return remote.receivePrivateMessages();
//   }

//   @override
//   Future<void> sendPrivateMessage(ChatMessageEntity msg) async {
//     final data = ChatMessageModel(
//       id: msg.id,
//       senderId: msg.senderId,
//       messageText: msg.messageText,
//       sentAt: msg.sentAt,
//       receiverId: msg.receiverId,
//       groupId: msg.groupId,
//       isRead: msg.isRead,
//     );
//     await remote.sendPrivateMessage(data);
//   }

//   @override
//   Future<List<ChatMessageEntity>> getGroupHistory(int groupId) async {
//     return await remote.fetchGroupHistory(groupId);
//   }

//   @override
//   Stream<ChatMessageEntity> getGroupMessagesStream() {
//     return remote.receiveGroupMessages();
//   }

//   @override
//   Future<void> sendGroupMessage(ChatMessageEntity msg) async {
//     await remote.sendGroupMessage(msg as ChatMessageModel);
//   }

//   @override
//   Future<List<ChatEntity>> getMessageList() async {
//     return await remote.fetchChatList();
//   }
// }
