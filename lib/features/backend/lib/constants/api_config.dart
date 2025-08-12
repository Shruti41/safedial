import 'package:http/http.dart' as http;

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
