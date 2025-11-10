import 'package:flutter/material.dart';
import 'package:myprovider/controllers/products_controller.dart';
import 'package:myprovider/models/user.dart';
import 'package:myprovider/service/apiservices.dart';
import 'package:myprovider/views/home.dart';
import 'package:provider/provider.dart';

class LoginController with ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  Apiservices apiservices = Apiservices();
  User? user;
  bool isObscure = true;

  void toggleobscure() {
    isObscure = !isObscure;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      user = await apiservices.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      notifyListeners();
      if (user != null) {
        context.read<ProductsController>().fetchdata(user!.access!);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Home()),
        );
      }
    }
  }
}
