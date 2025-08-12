import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';

class UserServices {
  /// Fetch user balance
  Future<double> userBalance(String userId) async {
    final response = await http.get(Uri.parse('$kBaseUrl/user/get_balance.php?user_id=$userId'),
    headers: {'Content-Type': 'application/json'},
    );
    final data = json.decode(response.body);
    if (response.statusCode == 200 && data['status'] == true) {
      return double.tryParse(data['data']['balance'].toString()) ?? 0.0;
    }
    return 0.0;
  }
}