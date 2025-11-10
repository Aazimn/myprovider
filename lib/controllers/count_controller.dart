import 'package:flutter/widgets.dart';

class CountController with ChangeNotifier {
  int count = 10;
  void increment() {
    count++;
    notifyListeners();
  }
  void decrement(){
    count--;
    notifyListeners();
  }
}
