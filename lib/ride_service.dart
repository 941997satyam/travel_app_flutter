
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:travel_app/ride_model.dart';

class RideService {
  static Future<List<RideModel>> fetchNearbyRides() async {
    final url = Uri.parse(
      "https://run.mocky.io/v3/0e94d6e1-7a7f-4b2f-9f8a-8c6c2e6a9d91",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => RideModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load rides");
    }
  }
}
