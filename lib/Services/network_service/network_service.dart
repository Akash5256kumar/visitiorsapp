import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:visitorapp/Util/app_urls.dart';

class NetworkService {
  static final NetworkService _instance = NetworkService._internal();

  // Private constructor
  NetworkService._internal();

  factory NetworkService() {
    return _instance;
  }

  // GET request
  Future<dynamic> get(String endpoint,{bool? exceptionalCase}) async {
    final url = Uri.parse('${AppUrls.baseURL}$endpoint');
    try {
      final response = await http.get(url);
      if(exceptionalCase != null && exceptionalCase == true && response.statusCode == 404){
        return jsonDecode(response.body);
      }
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  // POST request
  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('${AppUrls.baseURL}$endpoint');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );
      print("response: ${response.body}" );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to post data');
      }
    } catch (e) {
      throw Exception('Failed to post data: $e');
    }
  }
}
