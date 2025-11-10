import 'package:flutter/material.dart';
import 'package:myprovider/controllers/products_controller.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _body(context));
  }

  _body(BuildContext context) {
    if (context.watch<ProductsController>().isloading) {
      return Center(child: CircularProgressIndicator());
    } else if (context.watch<ProductsController>().productlist!.isEmpty) {
      return Center(child: Text("No data"));
    } else {
      return ListView.builder(
        itemCount: context.watch<ProductsController>().productlist!.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(
                "${context.watch<ProductsController>().productlist![index].id}",
              ),
            ),
            title: Text(
              "${context.watch<ProductsController>().productlist![index].name}",
            ),
            subtitle: Text(
              "${context.watch<ProductsController>().productlist![index].description}",
            ),
            trailing: Text(
              "${context.watch<ProductsController>().productlist![index].price}",
            ),
          );
        },
      );
    }
  }
}
