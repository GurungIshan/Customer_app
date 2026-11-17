import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mero_din_app/core/constants/api_constants.dart';

import '../models/slider_model.dart';
import '../models/notice_model.dart';
import '../models/running_notice_model.dart';

abstract class CleanKathmanduRemoteDataSource {
  Future<List<SliderModel>> getSliders();

  Future<List<NoticeModel>> getNotices();

  Future<RunningNoticeModel> getRunningNotice();
}

class CleanKathmanduRemoteDataSourceImpl
    implements CleanKathmanduRemoteDataSource {
  final http.Client client;

  CleanKathmanduRemoteDataSourceImpl({
    required this.client,
  });

  // GET SLIDERS
  @override
  Future<List<SliderModel>> getSliders() async {
    final url = Uri.https(
      "env-dashboard-api.upcodenepal.com",
      "/api/GetActiveSlides",
      {
        "ClientCode": "c7",
      },
    );

    final response = await client.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      return jsonData.map((e) => SliderModel.fromJson(e)).toList();
    }

    throw Exception(
      'Failed to load sliders: ${response.statusCode}',
    );
  }

  // GET NOTICES
  @override
  Future<List<NoticeModel>> getNotices() async {
    final url = Uri.parse(
      "${ApiConstants.envBaseURL}/api/Notice/ServerSearch",
    );

    final body = {
      "model": {
        "draw": 0,
        "start": 1,
        "length": 10,
        "search": {"value": "", "regex": ""}
      },
      "param": {
        "clientCode": "c7",
        "noticeInfoID": 0,
        "title": "",
        "description": "",
        "validFrom": "",
        "validTo": "",
        "order": 0,
        "sn": 0
      }
    };

    final response = await client.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      if (decoded is Map<String, dynamic> && decoded["data"] != null) {
        return (decoded["data"] as List)
            .map((e) => NoticeModel.fromJson(e))
            .toList();
      }

      return [];
    }

    throw Exception(
      'Failed to load notices: ${response.statusCode}',
    );
  }

  // GET RUNNING NOTICE
  @override
  Future<RunningNoticeModel> getRunningNotice() async {
    final url = Uri.parse(
      "https://kmc-webpanel-api.upcodenepal.com/GetRunningNotice",
    );

    final response = await client.post(
      url,
      headers: {
        "Content-Type": "text/plain",
      },
      body: jsonEncode({}),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      if (decoded["Success"] == true &&
          decoded["Data"] != null &&
          (decoded["Data"] as List).isNotEmpty) {
        return RunningNoticeModel.fromJson(
          decoded["Data"][0],
        );
      }

      throw Exception("No running notice found");
    }

    throw Exception(
      'Failed to load running notice: ${response.statusCode}',
    );
  }
}
