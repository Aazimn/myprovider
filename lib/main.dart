// import 'package:flutter/material.dart';
// import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
// import 'package:myprovider/controllers/count_controller.dart';
// import 'package:myprovider/controllers/login_controller.dart';
// import 'package:myprovider/controllers/products_controller.dart';
// import 'package:myprovider/service/network_service.dart';
// import 'package:myprovider/views/connectivity_screen.dart';
// import 'package:myprovider/views/language_screen.dart';
// import 'package:myprovider/views/login_screen.dart';
// import 'package:provider/provider.dart';

// void main() {
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider<CountController>(
//           create: (_) => CountController(),
//         ),
//         ChangeNotifierProvider<LoginController>(
//           create: (_) => LoginController(),
//         ),
//         ChangeNotifierProvider<ProductsController>(
//           create: (_) => ProductsController(),
//         ),
//         ChangeNotifierProvider<NetworkService>(create: (_) => NetworkService()),
//       ],
//       child: MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       home: RegistrationScreen(),
//       builder: FlutterSmartDialog.init(),
//       navigatorObservers: [FlutterSmartDialog.observer],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_locales/flutter_locales.dart';
import 'package:myprovider/views/language_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Locales.init(['en', 'ml']);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LocaleBuilder(
      builder: (locale) => MaterialApp(
        title: 'Localized App',
        localizationsDelegates: Locales.delegates,
        supportedLocales: Locales.supportedLocales,
        locale: locale,
        theme: ThemeData(primarySwatch: Colors.deepPurple),
        home: const RegistrationScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
