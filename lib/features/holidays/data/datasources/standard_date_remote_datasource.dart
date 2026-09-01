import 'package:dio/dio.dart';
import 'package:mero_din_app/features/holidays/data/models/standard_data_model.dart';
import 'package:mero_din_app/core/services/auth_service.dart';

abstract class StandardDateRemoteDataSource {
  Future<List<StandardDateModel>> fetchStandardDates();
}

class StandardDateRemoteDataSourceImpl implements StandardDateRemoteDataSource {
  final Dio dio;
  final AuthService authService;

  StandardDateRemoteDataSourceImpl(this.dio, this.authService);

  @override
  Future<List<StandardDateModel>> fetchStandardDates() async {
    // final token = authService.token ?? '';

    final payload = {
      "model": {
        "draw": 0,
        "start": 0,
        "length": 9999,
        "search": {"value": "", "regex": ""},
      },
      "param": {"StandardDatesID": 0},
    };

    final response = await dio.post(
      'https://gtsapi.soft-acc.com/StandardDates/ServerSearch',
      data: payload,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJodHRwOi8vc2NoZW1hcy54bWxzb2FwLm9yZy93cy8yMDA1LzA1L2lkZW50aXR5L2NsYWltcy9uYW1laWRlbnRpZmllciI6IjE1IiwianRpIjoiODJkNGYwNWItYjJmZC00NTNlLWFjNjItNDQxZjliYjI0MWM5IiwiY29tcGFueWNvZGUiOiJndHMiLCJ1c2VybmFtZSI6Im1hbmdhbCIsInVzZXJncm91cGlkIjoiMyIsInVzZXJncm91cGNvZGUiOiJTRUMiLCJleHAiOjE3NjE5MDU3NTEsImlzcyI6Imh0dHA6Ly9sb2NhbGhvc3Q6NjE5NTUiLCJhdWQiOiJodHRwOi8vbG9jYWxob3N0OjQyMDAifQ.YQdFAbw4j55JGNkP3-jXWKGSwR8tciPvUmVR5UxN0LQ',
          'accept': '*/*',
        },
      ),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['data'];
      return data.map((e) => StandardDateModel.fromJson(e)).toList();
    } else {
      throw Exception(
        'Failed to fetch standard dates (Status: ${response.statusCode})',
      );
    }
  }
}
