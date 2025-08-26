import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'routes.dart';
import 'core/theme/theme_provider.dart';
import 'controllers/product_controller.dart';
import 'controllers/cart_controller.dart';
import 'services/local_storage.dart';
import 'models/cart_item.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

 
  await Hive.initFlutter();
  Hive.registerAdapter(CartItemAdapter()); 
  await LocalStorage.init(); 

  runApp(const AppRoot());
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
            create: (_) => ProductController()..fetchProducts()),
        ChangeNotifierProvider(
            create: (_) => CartController()..loadFromStorage()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) => MaterialApp(
          title: 'Shopifyy',
          debugShowCheckedModeBanner: false,
          themeMode: theme.mode,
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.teal,
            brightness: Brightness.light,
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.teal,
            brightness: Brightness.dark,
          ),

   
          initialRoute: Routes.splash,
          onGenerateRoute: Routes.generateRoute,
        ),
      ),
    );
  }
}
