import 'dart:async';

import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:signalr_netcore/signalr_client.dart';

class SignalrService {
  final AuthService authService;
  late HubConnection hubConnection;
  final _privateController = StreamController<Map<String, dynamic>>.broadcast();
  final _groupController = StreamController<Map<String, dynamic>>.broadcast();
  SignalrService(this.authService) {
    hubConnection = HubConnectionBuilder()
        .withUrl(
          "${ApiConstants.baseUrl}/chatHub",
          options: HttpConnectionOptions(
            transport: HttpTransportType.WebSockets,
            accessTokenFactory: () async => authService.token!,
          ),
        )
        .build();
    _configureListeners();
  }
  void _configureListeners() {
    hubConnection.on("ReceivePrivateMessage", (args) {
      try {
        if (args != null && args.isNotEmpty) {
          _privateController.add(args[0] as Map<String, dynamic>);
        }
      } catch (e) {
        print(e.toString());
      }
    });
    hubConnection.on("ReceiveGroupMessage", (args) {
      if (args != null && args.isNotEmpty) {
        _groupController.add(args[0] as Map<String, dynamic>);
      }
    });
  }

  Stream<Map<String, dynamic>> get privateRawStream =>
      _privateController.stream;
  Stream<Map<String, dynamic>> get groupRawStream => _groupController.stream;

  Future<void> start() async {
    if (hubConnection.state != HubConnectionState.Connected) {
      await hubConnection.start();
    }
  }

  Future<void> stop() async {
    if (hubConnection.state == HubConnectionState.Connected) {
      await hubConnection.stop();
    }
  }

  void dispose() {
    _privateController.close();
    _groupController.close();
  }
}
