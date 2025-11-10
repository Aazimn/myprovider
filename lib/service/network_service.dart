import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NetworkService with ChangeNotifier {
  bool _iscconnected = false;
  bool get iscconnected => _iscconnected;

  set isconnected(bool value) {
    _iscconnected = value;
  }

  String _statusMessage = "cheching..";

  String get statusmessges => _statusMessage;

  late StreamSubscription _streamSubscription;
  final Connectivity _connectivity = Connectivity();

  NetworkService() {
    _init();
  }

  Future<void> _init() async {
    await _checkInternet();
    _streamSubscription = _connectivity.onConnectivityChanged.listen((_) {
      _checkInternet();
    });
  }

  Future<void> _checkInternet() async {
    var connectivityresult = await _connectivity.checkConnectivity();
    if (connectivityresult.first == ConnectivityResult.none) {
      _iscconnected = false;
      _statusMessage = "No Network Connection";
      notifyListeners();
      return;
    } else if (connectivityresult.first == ConnectivityResult.wifi) {
      _iscconnected = true;
      _statusMessage = "Wifi Connectied";
      notifyListeners();
      return;
    } else if (connectivityresult.first == ConnectivityResult.ethernet) {
      _iscconnected = true;
      _statusMessage = "Ethernet Connectied";
      notifyListeners();
      return;
    } else if (connectivityresult.first == ConnectivityResult.mobile) {
      _iscconnected = true;
      _statusMessage = "Mobile data Connectied";
      notifyListeners();
      return;
    } else {
      try {
        final resp = await http.get(
          Uri.parse("https://pub.dev/packages/connectivity_plus"),
        );
        if (resp.statusCode == 200) {
          _iscconnected = true;
          _statusMessage = "Connected";
          notifyListeners();
        }
      } catch (e) {
        _iscconnected = false;
        _statusMessage = "No Connection";
        notifyListeners();
      }

      return;
    }
  }
}
