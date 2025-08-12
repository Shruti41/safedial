import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
  fetchUsers(); // you can also call this from a button or initState
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: Center(child: Text('Fetching...'))),
    );
  }
}

Future<void> fetchUsers() async {
  final response = await http.get(
    Uri.parse(
      'https://us-central1-safedial-ca0ba.cloudfunctions.net/api/users',
    ),
  );

  if (response.statusCode == 200) {
    print('Users: ${response.body}');
  } else {
    print('Failed to load users');
  }
}
