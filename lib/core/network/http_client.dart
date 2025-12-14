import 'package:http/http.dart' as http;

class HttpClient {
  final http.Client client = http.Client();
  
  static final HttpClient _instance = HttpClient._internal();
  
  factory HttpClient() => _instance;
  
  HttpClient._internal();
}