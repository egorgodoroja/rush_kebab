import "dart:convert";
import "package:http/http.dart" as http;
import "package:get_it/get_it.dart";

class Client{

  final String hostUrl;

  Client(this.hostUrl);

  Future<Map<String, dynamic>> getPairOfTokensByRefresh(String refreshToken) async {
    Uri url = Uri.parse("$hostUrl/api/refresh");
    final headers = {
      "Content-type": "application/json"
    };
    final body = {
      "rt": refreshToken
    };
    final res = await http.post(url, headers: headers, body: jsonEncode(body));
    if(res.statusCode!=200){
      throw Exception("Invalid status code ${res.statusCode}");
    }
    final json = jsonDecode(res.body);
    return json;
  }

  Future<bool> signIn(String phoneNumber) async {
    Uri url = Uri.parse("$hostUrl/api/sign_in");
    final headers = {
      "Content-type": "application/json"
    };
    final body = {
      "phone_number": phoneNumber
    };
    final res = await http.post(url, headers: headers, body: body);
    if(![200, 201].contains(res.statusCode)){
      throw Exception("Invalid status code ${res.statusCode}");
    }
    return true;
  }
}