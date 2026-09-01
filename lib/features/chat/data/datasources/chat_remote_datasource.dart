// // data/datasources/chat_remote_data_source.dart
// import 'dart:async';
// import 'package:dio/dio.dart';
// import 'package:mero_din_app/core/constants/api_constants.dart';
// import 'package:mero_din_app/core/services/signalr_service.dart';
// import 'package:mero_din_app/features/chat/data/models/chat_model.dart';
// import 'package:signalr_netcore/signalr_client.dart';
// import '../models/chat_message_model.dart';

// abstract class ChatRemoteDataSource {
//   Future<List<ChatMessageModel>> fetchPrivateHistory(int reciverID);
//   Future<List<ChatMessageModel>> fetchGroupHistory(int groupId);

//   Stream<ChatMessageModel> receivePrivateMessages();
//   Stream<ChatMessageModel> receiveGroupMessages();

//   Future<void> sendPrivateMessage(ChatMessageModel msg);
//   Future<void> sendGroupMessage(ChatMessageModel msg);
//   Future<List<ChatModel>> fetchChatList();
// }

// class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
//   final SignalrService signalR;
//   final Dio dio;

//   ChatRemoteDataSourceImpl(this.signalR, this.dio);

//   @override
//   Stream<ChatMessageModel> receivePrivateMessages() {
//     return signalR.privateRawStream.map(
//       (data) => ChatMessageModel.fromJson(data),
//     );
//   }

//   @override
//   Stream<ChatMessageModel> receiveGroupMessages() {
//     return signalR.groupRawStream.map(
//       (data) => ChatMessageModel.fromJson(data),
//     );
//   }

//   @override
//   Future<void> sendPrivateMessage(ChatMessageModel msg) async {
//     try {
//       if (signalR.hubConnection.state != HubConnectionState.Connected) {
//         await signalR.start();
//       }
//       await signalR.hubConnection.invoke(
//         'SendPrivateMessage',
//         args: [?msg.receiverId, msg.messageText, ''],
//       );
//     } catch (e) {
//       throw e.toString();
//     }
//   }

//   @override
//   Future<void> sendGroupMessage(ChatMessageModel msg) async {
//     if (signalR.hubConnection.state != HubConnectionState.Connected) {
//       await signalR.start();
//     }
//     await signalR.hubConnection.invoke(
//       'SendGroupMessage',
//       args: [?msg.groupId, msg.messageText, ''],
//     );
//   }

//   @override
//   Future<List<ChatMessageModel>> fetchPrivateHistory(int reciverID) async {
//     try {
//       final response = await dio.get(
//         '${ApiConstants.baseUrl}/history/private/$reciverID',
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final List<dynamic> rawList = response.data;
//         final List<ChatMessageModel> data = rawList
//             .map((e) => ChatMessageModel.fromJson(e as Map<String, dynamic>))
//             .toList();

//         return data;
//       } else {
//         return [];
//       }
//     } on DioException catch (e) {
//       throw Exception('Dio error: ${e.message}');
//     } catch (e) {
//       throw e.toString();
//     }
//   }

//   @override
//   Future<List<ChatMessageModel>> fetchGroupHistory(int groupId) async {
//     try {
//       final response = await dio.put(
//         '${ApiConstants.baseUrl}/history/group/$groupId',
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final List<ChatMessageModel> data = response.data
//             .map((e) => ChatGroupModel.fromJson(e))
//             .toList();
//         return data;
//       } else {
//         return [];
//       }
//     } on DioException catch (e) {
//       throw Exception('Dio error: ${e.message}');
//     } catch (e) {
//       throw e.toString();
//     }
//   }

//   @override
//   Future<List<ChatModel>> fetchChatList() async {
//     try {
//       final response = await dio.get('${ApiConstants.baseUrl}/GetChatList');

//       if (response.statusCode == 200) {
//         final List<dynamic> rawList = response.data;
//         final List<ChatModel> data = rawList
//             .map((e) => ChatModel.fromJson(e as Map<String, dynamic>))
//             .toList();

//         return data;
//       } else {
//         return [];
//       }
//     } on DioException catch (e) {
//       throw Exception('Dio error: ${e.message}');
//     } catch (e) {
//       throw e.toString();
//     }
//   }
// }
