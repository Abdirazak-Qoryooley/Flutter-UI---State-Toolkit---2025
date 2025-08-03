import 'package:come_back_2025/model/activity.dart';
import 'package:come_back_2025/services/api_service.dart';
import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<Activity> _activityFuture;

  @override
  void initState() {
    super.initState();
    _activityFuture = fetchActivity();
  }

  void _refresh() {
    setState(() {
      _activityFuture = fetchActivity();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bored API Example")),
      body: FutureBuilder<Activity>(
        future: _activityFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            final activity = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("🎯 Activity: ${activity.activity}", style: TextStyle(fontSize: 18)),
                  Text("📌 Type: ${activity.type}"),
                  Text("👥 Participants: ${activity.participants}"),
                  Text("💰 Price: ${activity.price}"),
                  Text("🔓 Accessibility: ${activity.accessibility}"),
                  if (activity.link.isNotEmpty) Text("🔗 Link: ${activity.link}"),
                  SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: _refresh,
                      child: Text("🔁 Get Another Activity"),
                    ),
                  )
                ],
              ),
            );
          } else {
            return const Center(child: Text("No activity found"));
          }
        },
      ),
    );
  }
}
