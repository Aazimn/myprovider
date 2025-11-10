import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myprovider/models/productsall.dart';
import 'package:myprovider/models/user.dart';

class Apiservices {
  final baseurl = "https://freeapi.luminartechnohub.com";
  Future<User?> login({required String email, required String password}) async {
    Uri url = Uri.parse("$baseurl/login");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
    };
    var body = jsonEncode({"email": email, "password": password});
    try {
      var response = await http.post(url,headers: headers,body: body);
      if(response.statusCode==200){
        var json = jsonDecode(response.body);
        var user = User.fromJson(json);
        return user;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<Data>?> getproducts(String token) async {
    Uri url = Uri.parse("$baseurl/products-all/");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.get(url, headers: headers);
      
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var resp = Productsall.fromJson(json);
        return resp.data;
      }
    } catch (e) {
      print("$e");
    }
    return null;
  }

}
