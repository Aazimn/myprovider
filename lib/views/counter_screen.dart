import 'package:flutter/material.dart';
import 'package:myprovider/controllers/count_controller.dart';
import 'package:provider/provider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CountController>(context);
    return Scaffold(
      body: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text("${provider.count}", style: TextStyle(fontSize: 30)),
          ),
          Center(
            child: Text(
              "${context.watch<CountController>().count}",
              style: TextStyle(fontSize: 30),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 60, right: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FloatingActionButton(
              onPressed: () {
                context.read<CountController>().increment();
                // provider.increment();
              },
              child: Icon(Icons.add),
            ),
            FloatingActionButton(
              onPressed: () {
                // context.read<CountController>().increment();
                provider.decrement();
              },
              child: Icon(Icons.dangerous),
            ),
          ],
        ),
      ),
    );
  }
}
