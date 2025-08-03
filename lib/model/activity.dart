class Activity {
  final String activity;
  final String type;
  final int participants;
  final double price;
  final String link;
  final String key;
  final double accessibility;

  Activity({
    required this.activity,
    required this.type,
    required this.participants,
    required this.price,
    required this.link,
    required this.key,
    required this.accessibility,
  });
factory Activity.fromJson(Map<String, dynamic> json) {
  return Activity(
    activity: json['activity'],
    type: json['type'],
    participants: json['participants'],
    price: double.tryParse(json['price'].toString()) ?? 0.0,
    link: json['link'],
    key: json['key'],
    accessibility: double.tryParse(json['accessibility'].toString()) ?? 0.0,
  );
}

}
