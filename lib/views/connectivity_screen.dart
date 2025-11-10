import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:myprovider/service/network_service.dart';
import 'package:provider/provider.dart';

class ConnectivityScreen extends StatelessWidget {
  const ConnectivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final network = Provider.of<NetworkService>(context);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(network.iscconnected ? "Connected" : "Not connected"),
          ),
          Center(child: Text(network.statusmessges)),
          ElevatedButton(
            onPressed: () {
              SmartDialog.showToast("Hai", displayTime: Duration(seconds: 3));
            },
            child: Text("Show"),
          ),
          ElevatedButton(
            onPressed: () {
              SmartDialog.showLoading();
            },
            child: Text("Show Loading"),
          ),
          ElevatedButton(
            onPressed: () {
              SmartDialog.show(
                builder: (context) {
                  return Container(
                    height: 200,
                    width: 200,
                    color: Colors.grey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        TextButton(
                          onPressed: () {
                            SmartDialog.dismiss();
                          },
                          child: Text("Stop"),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            child: Text("Stop"),
          ),
        ],
      ),
    );
  }
}
