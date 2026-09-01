import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mero_din_app/features/welcome_screen/data/models/slider_model.dart';
Future<List<SliderModel>> fetchSliders() async {
  final url = Uri.https(
    "env-dashboard-api.upcodenepal.com",
    "/api/GetActiveSlides",
    {
      "ClientCode": "c7",
    },
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List jsonData = jsonDecode(response.body);
    return jsonData.map((e) => SliderModel.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load sliders');
  }
}
