import 'dart:convert';
import 'package:come_back_2025/model/activity.dart';
import 'package:http/http.dart' as http;

Future<Activity> fetchActivity() async {
  final response = await http.get(Uri.parse('https://bored-api.appbrewery.com/random'));

  if (response.statusCode == 200) {
    return Activity.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load activity');
  }
}
