import 'package:flutter/foundation.dart';
import 'package:myprovider/models/productsall.dart';
import 'package:myprovider/service/apiservices.dart';

class ProductsController with ChangeNotifier {
  List<Data>? productlist = [];
  bool isloading = false;
  Apiservices apiservices = Apiservices();
  void toggle() {
    isloading != isloading;
    notifyListeners();
  }

  Future<void> fetchdata(String token) async {
    toggle();
    productlist = await apiservices.getproducts(token);
    toggle();
  }
}
